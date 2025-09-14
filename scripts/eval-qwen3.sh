#!/bin/sh

BASEDIR=$(dirname "$0")
cd $BASEDIR/..
echo Current Directory:
pwd

export DATA_PATH=dataset/amazon_reviews.csv
export OUTPUT_COLUMN="Review-sentiment"
export RESULTS_CSV=results/qwen3-amazon.csv

./scripts/eval-ollama-model.sh qwen3:0.6b $RESULTS_CSV
./scripts/eval-ollama-model.sh qwen3:1.7b $RESULTS_CSV
./scripts/eval-ollama-model.sh qwen3:4b $RESULTS_CSV
./scripts/eval-ollama-model.sh qwen3:8b $RESULTS_CSV
./scripts/eval-ollama-model.sh qwen3:14b $RESULTS_CSV
./scripts/eval-ollama-model.sh qwen3:30b $RESULTS_CSV
./scripts/eval-ollama-model.sh qwen3:32b $RESULTS_CSV
