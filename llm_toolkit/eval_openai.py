import os
import sys
import time
import traceback
from dotenv import find_dotenv, load_dotenv
from openai import OpenAI
from ollama import chat

found_dotenv = find_dotenv(".env")

if len(found_dotenv) == 0:
    found_dotenv = find_dotenv(".env.example")
print(f"loading env vars from: {found_dotenv}")
load_dotenv(found_dotenv, override=False)

path = os.path.dirname(found_dotenv)
print(f"Adding {path} to sys.path")
sys.path.append(path)

from llm_toolkit.data_utils import *


def invoke_openai_api(
    system_prompt,
    user_prompt,
    input,
    max_tokens=None,
    model="gpt-4o-mini",
    base_url=None,
    api_key=None,
    reasoning_effort=None,
    debug=False,
):
    client = OpenAI(api_key=api_key, base_url=base_url)

    messages = [
        {"role": "system", "content": system_prompt},
        {"role": "user", "content": user_prompt.format(input=input)},
    ]
    if debug:
        print(f"\nInvoking Model: {model}")
        print(f"Messages: {messages}")

    retries = 0
    max_retries = 3
    while retries < max_retries:
        try:
            response = (
                client.chat.completions.create(
                    model=model,
                    messages=messages,
                    max_tokens=max_tokens,
                    reasoning_effort=reasoning_effort,
                    options={"num_ctx": max_tokens} if max_tokens else None,
                )
                if reasoning_effort and base_url is None  # OpenAI API
                else chat(
                    model,
                    messages=messages,
                    think=reasoning_effort,
                    options={"num_ctx": max_tokens} if max_tokens else None,
                )  # Ollama API uses 'think' for reasoning effort
            )

            if debug:
                print(f"Response: {response}")

            message = (
                response.message
                if hasattr(response, "message")
                else response.choices[0].message
            )

            if debug:
                print(f"Message: {message}")

            result = {"content": message.content}

            if (
                hasattr(message, "reasoning_content")
                or hasattr(message, "reasoning")
                or hasattr(message, "thinking")
            ):
                result["reasoning_content"] = (
                    message.reasoning
                    if hasattr(message, "reasoning")
                    else (
                        message.reasoning_content
                        if hasattr(message, "reasoning_content")
                        else message.thinking
                    )
                )

            parts = result["content"].split("</think>")
            if len(parts) > 1:
                result["content"] = parts[1].strip()
                result["reasoning_content"] = parts[0].replace("<think>", "").strip()

            result["retries"] = retries
            break
        except Exception as e:
            print(f"Exception: {e}")
            traceback.print_exc()
            result = {"content": "Error: " + str(e)}
            retries += 1

    if debug:
        print(f"Result: {result}")

    return result


def eval_dataset_using_openai_api(
    system_prompt,
    user_prompt,
    eval_dataset,
    input_column,
    model="gpt-4o-mini",
    max_tokens=8192,
    base_url=None,
    api_key=None,
    reasoning_effort=None,
    debug=False,
):
    if debug:
        print("base_url:", base_url)
        print(
            "api_key:", api_key[-4:]
        )  # Print last 4 characters of API key for security

    total = len(eval_dataset)
    predictions = []

    for i in tqdm(range(total)):
        output = invoke_openai_api(
            system_prompt,
            user_prompt,
            eval_dataset[input_column][i],
            model=model,
            max_tokens=max_tokens,
            base_url=base_url,
            api_key=api_key,
            reasoning_effort=reasoning_effort,
            debug=i == 0 and debug,
        )
        predictions.append(output)

    return predictions


def evaluate_model_with_num_shots(
    model_name,
    data_path,
    results_path,
    range_num_shots=[0, 5, 10, 20, 30, 40, 50],
    start_num_shots=0,
    end_num_shots=50,
    max_entries=0,
    input_column="Text",
    output_column="Review-sentiment",
    result_column_name=None,
    random_state=42,
    reasoning_effort=None,
    use_test2=False,
    debug=False,
    warmUp=False,
):
    if warmUp:
        print(f"Warming up the model {model_name} ...")
        max_entries = 1
    else:
        print(f"Evaluating model: {model_name}")

    datasets = prepare_dataset(
        data_path,
        input_column,
        output_column,
        max_entries=max_entries,
        use_test2=use_test2,
    )
    # print_row_details(datasets["test"].to_pandas())

    for num_shots in range_num_shots:
        if num_shots < start_num_shots:
            continue
        if num_shots > end_num_shots:
            break

        if not warmUp:
            print(f"* Evaluating with num_shots: {num_shots}")

        system_prompt, user_prompt = get_prompt_templates(
            datasets["train"],
            num_shots=num_shots,
            input_column=input_column,
            output_column=output_column,
            remove_double_curly_brackets=True,
            random_state=random_state,
            debug=debug,
        )

        start_time = time.time()  # Start time

        openai_compatible = (
            not (model_name.startswith("gpt") or model_name.startswith("o"))
            or "oss" in model_name
        )
        predictions = eval_dataset_using_openai_api(
            system_prompt,
            user_prompt,
            datasets["test"],
            input_column,
            model=model_name,
            base_url=(os.getenv("BASE_URL") if openai_compatible else None),
            api_key=(
                os.getenv("DEEPSEEK_API_KEY")
                if openai_compatible and "DEEPSEEK_API_KEY" in os.environ
                else os.environ.get("OPENAI_API_KEY")
            ),
            reasoning_effort=reasoning_effort,
            debug=debug,
        )

        end_time = time.time()  # End time
        exec_time = end_time - start_time  # Execution time
        if not warmUp:
            print(
                f"*** Execution time for num_shots {num_shots}: {exec_time:.2f} seconds"
            )
        else:
            print(
                f"*** Warm-up time for num_shots {num_shots}: {exec_time:.2f} seconds"
            )
            break  # Only warm up once

        model_name_with_shots = (
            result_column_name
            if result_column_name
            else f"{model_name}/shots-{num_shots:02d}({exec_time / len(datasets['test']):.3f})"
        )

        try:
            on_num_shots_step_completed(
                model_name_with_shots,
                datasets["test"],
                output_column,
                predictions,
                results_path,
            )
        except Exception as e:
            print(e)


if __name__ == "__main__":
    model_name = os.getenv("MODEL_NAME")
    data_path = os.getenv("DATA_PATH")
    results_path = os.getenv("RESULTS_PATH")
    start_num_shots = int(os.getenv("START_NUM_SHOTS", 0))
    end_num_shots = int(os.getenv("END_NUM_SHOTS", 50))
    max_entries = int(os.getenv("MAX_ENTRIES", 0))
    output_column = os.getenv("OUTPUT_COLUMN", "Review-sentiment")
    random_state = int(os.getenv("RANDOM_STATE", 42))
    reasoning_effort = os.getenv("REASONING_EFFORT")
    use_test2 = os.getenv("USE_TEST2", "false").lower() == "true"

    if reasoning_effort:
        reasoning_effort = (
            True
            if reasoning_effort.lower() == "true"
            else False if reasoning_effort.lower() == "false" else reasoning_effort
        )

    print(
        model_name,
        data_path,
        results_path,
        start_num_shots,
        end_num_shots,
    )

    print(f"RANDOM_STATE: {random_state}")
    print(f"REASONING_EFFORT: {reasoning_effort}")
    print(f"USE_TEST2: {use_test2}")

    evaluate_model_with_num_shots(
        model_name,
        data_path,
        results_path=results_path,
        input_column="Text",
        output_column=output_column,
        start_num_shots=start_num_shots,
        end_num_shots=end_num_shots,
        max_entries=max_entries,
        random_state=random_state,
        reasoning_effort=reasoning_effort,
        use_test2=use_test2,
        warmUp=True,
    )

    evaluate_model_with_num_shots(
        model_name,
        data_path,
        results_path=results_path,
        input_column="Text",
        output_column=output_column,
        start_num_shots=start_num_shots,
        end_num_shots=end_num_shots,
        max_entries=max_entries,
        random_state=random_state,
        reasoning_effort=reasoning_effort,
        use_test2=use_test2,
        debug=max_entries > 0,
    )
