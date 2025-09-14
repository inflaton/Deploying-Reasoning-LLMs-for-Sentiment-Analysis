#!/bin/sh

BASEDIR=$(dirname "$0")
cd $BASEDIR/..
echo Current Directory:
pwd

export MODEL_NAME=$1

if [ -z "$MODEL_NAME" ]; then
  echo "Usage: $0 <model_name> <results_path>"
  exit 1
fi

export RESULTS_PATH=$2

if [ -z "$RESULTS_PATH" ]; then
  echo "Usage: $0 <model_name> <results_path>"
  exit 1
fi

SHOTS=$3
if [ -z "$SHOTS" ]; then
  echo "Evaluating with default shots"
else
    export START_NUM_SHOTS=$SHOTS
    export END_NUM_SHOTS=$SHOTS
    echo "Evaluating with $SHOTS shot(s) only"
fi

echo "Evaluating model: $MODEL_NAME"

# ollama run $MODEL_NAME "hi"

echo "Results Path: $RESULTS_PATH"
echo "Running evaluation script..."
python llm_toolkit/eval_openai.py

ollama stop $MODEL_NAME
echo "Evaluation completed for model: $MODEL_NAME"