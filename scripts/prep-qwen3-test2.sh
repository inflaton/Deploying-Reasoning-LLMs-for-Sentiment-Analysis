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
export RESULTS_CSV=results/qwen3-amazon-test2.csv
export USE_TEST2=true

ollama pull qwen3:4b-q4_K_M #20
ollama pull qwen3:4b-q8_0 #20
ollama pull qwen3:4b-fp16 #20

ollama pull qwen3:1.7b #50
ollama pull qwen3:4b #20
ollama pull qwen3:8b #30

ollama pull qwen3:1.7b-q8_0 #50
ollama pull qwen3:4b-thinking-2507-q8_0 #20

if [ "$RUNNING_ON_MACOS" = true ]; then
    ollama pull qwen3:8b-q8_0 #30
fi

ollama pull qwen3:1.7b-fp16 #50

if [ "$RUNNING_ON_MACOS" = true ]; then
    ollama pull qwen3:4b-thinking-2507-fp16 #20
    ollama pull qwen3:8b-fp16 #30 
fi
