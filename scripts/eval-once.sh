#!/bin/sh

BASEDIR=$(dirname "$0")
cd $BASEDIR/..
echo Current Directory:
pwd

export DATA_PATH=dataset/amazon_reviews.csv
export OUTPUT_COLUMN="Review-sentiment"
export RESULTS_CSV=results/test-amazon-1.csv
export END_NUM_SHOTS=0
export MAX_ENTRIES=1

./scripts/eval-ollama-model.sh qwen3:0.6b $RESULTS_CSV
./scripts/eval-ollama-model.sh qwen3:1.7b $RESULTS_CSV
./scripts/eval-ollama-model.sh qwen3:4b $RESULTS_CSV
./scripts/eval-ollama-model.sh qwen3:8b $RESULTS_CSV
./scripts/eval-ollama-model.sh qwen3:14b $RESULTS_CSV
./scripts/eval-ollama-model.sh qwen3:30b $RESULTS_CSV
./scripts/eval-ollama-model.sh qwen3:32b $RESULTS_CSV

./scripts/eval-ollama-model.sh deepseek-r1:8b $RESULTS_CSV
./scripts/eval-ollama-model.sh deepseek-r1:14b $RESULTS_CSV
./scripts/eval-ollama-model.sh deepseek-r1:32b $RESULTS_CSV
./scripts/eval-ollama-model.sh deepseek-r1:70b $RESULTS_CSV

./scripts/eval-ollama-model.sh gpt-oss:20b $RESULTS_CSV
./scripts/eval-ollama-model.sh gpt-oss:120b $RESULTS_CSV

# ollama ps
# NAME          ID              SIZE      PROCESSOR    CONTEXT    UNTIL   
# qwen3:0.6b    7df6b6e09427    6.1 GB    100% GPU     8192       Forever
# qwen3:1.7b    8f68893c685c    6.8 GB    100% GPU     8192       Forever    
# qwen3:4b      2bfd38a7daaf    11 GB     100% GPU     8192       Forever    
# qwen3:8b      500a1f067a9f    13 GB     100% GPU     8192       Forever    
# qwen3:14b     bdbd181c33f2    19 GB     100% GPU     8192       Forever    
# qwen3:30b     e50831eb2d91    26 GB     100% GPU     8192       Forever    
# qwen3:32b     030ee887880f    40 GB     100% GPU     8192       Forever    

# qwen3:4b-thinking-2507-q4_K_M 2.5GB 256K Text
# e55aed6fe643 1 week ago
# qwen3:4b         e55aed6fe643    11 GB    100% GPU     8192       Forever    

# qwen3:1.7b-q8_0    29b6a7a420a4    7.6 GB    100% GPU     8192       Forever    
# qwen3:4b-q8_0      6461746fd6b5    13 GB     100% GPU     8192       Forever    
# qwen3:8b-q8_0      e56358ca25dd    17 GB     100% GPU     8192       Forever    

# qwen3:1.7b-fp16    e9354f6174db    9.2 GB    100% GPU     8192       Forever    
# qwen3:4b-fp16      c2a4b6294479    16 GB     100% GPU     8192       Forever    
# qwen3:8b-fp16      0b358e6e9d8c    24 GB     100% GPU     8192       Forever    


# ollama ps
# NAME               ID              SIZE     PROCESSOR    CONTEXT    UNTIL   
# deepseek-r1:8b     6995872bfe4c    13 GB    100% GPU     8192       Forever    
# deepseek-r1:14b    c333b7232bdb    18 GB    100% GPU     8192       Forever    
# deepseek-r1:32b    edba8017331d    31 GB    100% GPU     8192       Forever    
# deepseek-r1:70b    d37b54d01a76    58 GB    100% GPU     8192       Forever    

# ollama ps
# NAME              ID              SIZE     PROCESSOR    CONTEXT    UNTIL   
# gpt-oss:20b       f2b8351c629c    23 GB    100% GPU     8192       Forever    
# gpt-oss:120b      735371f916a9    81 GB    100% GPU     8192       Forever    
