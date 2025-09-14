#!/bin/sh

BASEDIR=$(dirname "$0")
cd $BASEDIR/..
echo Current Directory:
pwd

export DATA_PATH=dataset/amazon_reviews.csv
export OUTPUT_COLUMN="Review-sentiment"
export RESULTS_CSV=results/amazon-test2-h100.csv
export USE_TEST2=true

# ./scripts/eval-ollama-model.sh qwen3:0.6b $RESULTS_CSV
# ./scripts/eval-ollama-model.sh qwen3:1.7b $RESULTS_CSV
# ./scripts/eval-ollama-model.sh qwen3:4b-q4_K_M $RESULTS_CSV
# ./scripts/eval-ollama-model.sh qwen3:8b $RESULTS_CSV
# ./scripts/eval-ollama-model.sh qwen3:14b $RESULTS_CSV
# ./scripts/eval-ollama-model.sh qwen3:30b $RESULTS_CSV
# ./scripts/eval-ollama-model.sh qwen3:32b $RESULTS_CSV

# ./scripts/eval-ollama-model.sh deepseek-r1:8b $RESULTS_CSV
# ./scripts/eval-ollama-model.sh deepseek-r1:14b $RESULTS_CSV
# ./scripts/eval-ollama-model.sh deepseek-r1:32b $RESULTS_CSV
# ./scripts/eval-ollama-model.sh deepseek-r1:70b $RESULTS_CSV

# export REASONING_EFFORT=low

# ./scripts/eval-ollama-model.sh gpt-oss:20b $RESULTS_CSV
# ./scripts/eval-ollama-model.sh gpt-oss:120b $RESULTS_CSV

# export REASONING_EFFORT=medium

# ./scripts/eval-ollama-model.sh gpt-oss:20b $RESULTS_CSV
# ./scripts/eval-ollama-model.sh gpt-oss:120b $RESULTS_CSV

export REASONING_EFFORT=high

# ./scripts/eval-ollama-model.sh gpt-oss:20b $RESULTS_CSV

export START_NUM_SHOTS=40
./scripts/eval-ollama-model.sh gpt-oss:120b $RESULTS_CSV
