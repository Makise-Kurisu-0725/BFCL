# conda create -n BFCL python=3.10
# conda activate BFCL

# cd /lpai/volumes/base-mindgpt-ali-sh-mix/yangshuling/eval/Gorilla_BFCL/bfcl_v4_251019/berkeley-function-call-leaderboard
# pip install -e .

# # 设置结果存储的根目录，默认为当前目录
# # export BFCL_PROJECT_ROOT="/lpai/volumes/base-mindgpt-ali-sh-mix/yangshuling/data/function_call/eval_res"

# # 如果你正在运行任何专有模型，请确保模型的API密钥已包含在你的.env文件中。像GPT、Claude、Mistral、Gemini、Nova这类模型都需要这些密钥。
# # cp bfcl_eval/.env.example .env


# export LOCAL_SERVER_ENDPOINT=10.80.12.135
# export LOCAL_SERVER_PORT=8012

# bfcl generate \
#   --model qwen3-32b \
#   --test-category single_turn \
#   --backend sglang \
#   --num-gpus 2 \
#   --gpu-memory-utilization 0.9 \
#   --local-model-path /lpai/dataset/qwen-models/0-1-0/Qwen3-32B
# # bfcl generate --model qwen3-32b --test-category multi_turn --skip-server-setup

# bfcl generate --model qwen3-32b --test-category single_turn --num-threads 64

# 模型推理
cd berkeley-function-call-leaderboard
# bfcl generate --model Qwen/Qwen3-32B-FC --temperature 0.7 --test-category single_turn,multi_turn --skip-server-setup
bfcl generate --model stage2_0609_v2 --temperature 0.7 --test-category single_turn,multi_turn --skip-server-setup


bfcl evaluate --model Qwen/Qwen3-32B-FC --test-category single_turn,multi_turn