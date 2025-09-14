# Deploying Reasoning LLMs for Sentiment Analysis: Architecture Trade-offs on Consumer Hardware
**Code & experiments for the paper:** [*Deploying Reasoning LLMs for Sentiment Analysis: Architecture Trade-offs on Consumer Hardware*](https://wi-lab.com/cyberchair/2025/icdm25/scripts/submit.php?subarea=S09&undisplay_detail=1&wh=/cyberchair/2025/icdm25/scripts/ws_submit.php)

**Note:** Most files in this repository are from [Explainable-Sentiment-Analysis-with-DeepSeek-R1](https://github.com/inflaton/Explainable-Sentiment-Analysis-with-DeepSeek-R1), with additional files added for this new paper.  

It supports:
- **Reproducible experiments** from the paper.
- **Explainability-focused evaluations** with confusion matrices, class-level metrics, and qualitative inspection tools.
- **Unified API wrappers** for OpenAI-compatible endpoints.

---

## Features
- **Prompt templates**: Few-shot examples with adjustable shot counts and dataset-aware label sets (2-, 3-, 5-, or 27-class sentiment).
- **Model integrations**:  
  - OpenAI endpoints
  - Ollama endpoints  
- **Evaluation metrics**: Accuracy, F1 (weighted/macro), reasoning intensity, and VRAM (peak memory usage durinng inference).  
- **Reproducibility**: Saves raw model predictions with timing; utilities for metric computation and visualization.  
- **Analysis notebooks**: Exploratory data analysis (EDA), few-shot performance trends, robustness checks, and plotting of figures/tables for the paper.  

---

## Repository Structure

```
llm_toolkit/       # Evaluation scripts + utilities
├── eval_openai.py      # Evaluate OpenAI-compatible APIs
├── data_utils.py       # Prompt templates, parsing, metrics, plotting, dataset prep
└── llm_utils.py        # Tokenization, batching, API helpers

dataset/           # Ground-truth CSVs + dataset documentation
notebooks/         # Analysis notebooks (EDA, robustness, explainability)
results/           # Saved predictions using 42 randam seed, metrics, and figures
scripts/                # helper shell scripts used for producing the results
```

## Setup
- **Python**: 3.10+ recommended  
- **Install dependencies**:
```bash
pip install -r requirements.txt
```

- **Configure environment:**

```bash
cp .env.example .env
```

- Set keys and paths in .env:
  - OPENAI_API_KEY — for OpenAI models
  - DEEPSEEK_API_KEY + BASE_URL — for DeepSeek/OpenAI-compatible endpoints
  - DATA_PATH — input CSV file
  - RESULTS_PATH — output CSV path

## Datasets

- Amazon Reviews:
  - 5-class (Review-sentiment)
  - 3-class collapsed (Review-basic-sentiment)
- IMDB Reviews:
	- Binary sentiment (Review-basic-sentiment)
- GoEmotions:
	- 27-class emotion labels (dataset/GoEmotions/emotions.txt)

## License

MIT — see LICENSE.
