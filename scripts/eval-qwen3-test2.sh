#!/bin/sh

BASEDIR=$(dirname "$0")
cd $BASEDIR/..
echo Current Directory:
pwd

RUNNING_ON_MACOS=false

if command -v nvidia-smi > /dev/null; then
    echo "nvidia-smi found. Assuming running on Linux."
else
    echo "nvidia-smi not found. Assuming running on MacOS."
    RUNNING_ON_MACOS=true
fi

# echo RUNNING_ON_MACOS: $RUNNING_ON_MACOS

export DATA_PATH=dataset/amazon_reviews.csv
export OUTPUT_COLUMN="Review-sentiment"
export RESULTS_CSV=results/qwen3-amazon-test2-$RUNNING_ON_MACOS.csv
export USE_TEST2=true

./scripts/eval-ollama-model.sh qwen3:1.7b $RESULTS_CSV 50

./scripts/eval-ollama-model.sh qwen3:4b-q4_K_M $RESULTS_CSV 20
./scripts/eval-ollama-model.sh qwen3:8b $RESULTS_CSV 30

./scripts/eval-ollama-model.sh qwen3:1.7b-q8_0 $RESULTS_CSV 50
./scripts/eval-ollama-model.sh qwen3:4b-q8_0 $RESULTS_CSV 20

if [ "$RUNNING_ON_MACOS" = true ]; then
    ./scripts/eval-ollama-model.sh qwen3:8b-q8_0 $RESULTS_CSV 30
fi

./scripts/eval-ollama-model.sh qwen3:1.7b-fp16 $RESULTS_CSV 50

if [ "$RUNNING_ON_MACOS" = true ]; then
    ./scripts/eval-ollama-model.sh qwen3:4b-fp16 $RESULTS_CSV 20
    ./scripts/eval-ollama-model.sh qwen3:8b-fp16 $RESULTS_CSV 30 
fi

# ./scripts/eval-ollama-model.sh qwen3:4b $RESULTS_CSV 20
# ./scripts/eval-ollama-model.sh qwen3:4b-thinking-2507-q8_0 $RESULTS_CSV 20

# if [ "$RUNNING_ON_MACOS" = true ]; then
#     ./scripts/eval-ollama-model.sh qwen3:4b-thinking-2507-fp16 $RESULTS_CSV 20
# fi
