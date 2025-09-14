#!/bin/sh

BASEDIR=$(dirname "$0")
cd $BASEDIR/..
echo Current Directory:
pwd

export DATA_PATH=dataset/amazon_reviews.csv
export OUTPUT_COLUMN="Review-sentiment"
export RESULTS_CSV=results/deepseek-amazon-h100.csv

BEST_SHOT_8B=40
BEST_SHOT_14B=30
BEST_SHOT_32B=50
BEST_SHOT_70B=30

./scripts/eval-ollama-model.sh deepseek-r1:8b $RESULTS_CSV 0
./scripts/eval-ollama-model.sh deepseek-r1:8b $RESULTS_CSV $BEST_SHOT_8B

./scripts/eval-ollama-model.sh deepseek-r1:14b $RESULTS_CSV 0
./scripts/eval-ollama-model.sh deepseek-r1:14b $RESULTS_CSV $BEST_SHOT_14B

./scripts/eval-ollama-model.sh deepseek-r1:32b $RESULTS_CSV 0
./scripts/eval-ollama-model.sh deepseek-r1:32b $RESULTS_CSV $BEST_SHOT_32B

./scripts/eval-ollama-model.sh deepseek-r1:70b $RESULTS_CSV 0
./scripts/eval-ollama-model.sh deepseek-r1:70b $RESULTS_CSV $BEST_SHOT_70B
