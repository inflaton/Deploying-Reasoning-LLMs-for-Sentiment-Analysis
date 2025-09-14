#!/bin/sh

BASEDIR=$(dirname "$0")
cd $BASEDIR/..
echo Current Directory:
pwd

export DATA_PATH=dataset/amazon_reviews.csv
export OUTPUT_COLUMN="Review-sentiment"
export RESULTS_CSV=results/gpt-oss-amazon.csv

export REASONING_EFFORT=low

./scripts/eval-ollama-model.sh gpt-oss:20b $RESULTS_CSV
./scripts/eval-ollama-model.sh gpt-oss:120b $RESULTS_CSV

export REASONING_EFFORT=medium

./scripts/eval-ollama-model.sh gpt-oss:20b $RESULTS_CSV
./scripts/eval-ollama-model.sh gpt-oss:120b $RESULTS_CSV

export REASONING_EFFORT=high

./scripts/eval-ollama-model.sh gpt-oss:20b $RESULTS_CSV
./scripts/eval-ollama-model.sh gpt-oss:120b $RESULTS_CSV
