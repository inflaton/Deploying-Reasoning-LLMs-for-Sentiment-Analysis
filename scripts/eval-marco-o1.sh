#!/bin/sh

BASEDIR=$(dirname "$0")
cd $BASEDIR/..
echo Current Directory:
pwd

export DATA_PATH=dataset/amazon_reviews.csv
export OUTPUT_COLUMN="Review-sentiment"

export RESULTS_CSV=results/amazon-test2-h100.csv
export USE_TEST2=true

./scripts/eval-ollama-model.sh marco-o1:7b $RESULTS_CSV

export RESULTS_CSV=results/amazon-marco-o1-h100.csv
export USE_TEST2=false

./scripts/eval-ollama-model.sh marco-o1:7b $RESULTS_CSV
