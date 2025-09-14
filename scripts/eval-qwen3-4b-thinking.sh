#!/bin/sh

BASEDIR=$(dirname "$0")
cd $BASEDIR/..
echo Current Directory:
pwd

export DATA_PATH=dataset/amazon_reviews.csv
export OUTPUT_COLUMN="Review-sentiment"
export RESULTS_CSV=results/qwen3-amazon.csv

./scripts/eval-ollama-model.sh qwen3:4b $RESULTS_CSV
