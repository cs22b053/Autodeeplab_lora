#!/bin/bash
#SBATCH --job-name=sim
#SBATCH --output=sim_%j.out
#SBATCH --error=sim_%j.err
#SBATCH --partition=longq
#SBATCH --qos=longq
#SBATCH --gres=gpu:a100:2       # Changed to 2 GPUs
#SBATCH --cpus-per-task=32
#SBATCH --mem=80000m           # Consider increasing RAM
#SBATCH --time=48:00:00

module load anaconda/2023.03-1
eval "$(conda shell.bash hook)"
conda activate pytorch_gpu1

nvidia-smi

rm -rf /scratch/ajin/Autodeeplab/autodeeplab/modeling/modules/build/
export TORCH_CXX_FLAGS="-std=c++14"
unset LD_LIBRARY_PATH

python train_autodeeplab.py \
 --dataset cityscapes \
 --batch-size 12 \
 --workers 16 \
 --gpu-ids 0,1 \
 --checkname cityscapes_search_cvar_lora \
 --alpha_epoch 20 \
 --filter_multiplier 8 \
 --resize 512 \
 --crop_size 321 \
 --lora_rank 16 \
 --lora_lr_multiplier 10.0
