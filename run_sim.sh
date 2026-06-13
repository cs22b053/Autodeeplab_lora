#!/bin/bash
#SBATCH --job-name=sim
#SBATCH --output=sim_%j.out
#SBATCH --error=sim_%j.err
#SBATCH --partition=longq
#SBATCH --qos=longq
#SBATCH --gres=gpu:a100:1
#SBATCH --cpus-per-task=32
#SBATCH --mem=40000m
#SBATCH --time=48:00:00

module load anaconda/2023.03-1

eval "$(conda shell.bash hook)"
conda activate pytorch_gpu1
#export LD_LIBRARY_PATH=$CONDA_PREFIX/lib:$LD_LIBRARY_PATH

nvidia-smi

# Clean up broken build files from previous attempts
rm -rf /scratch/ajin/Autodeeplab/autodeeplab/modeling/modules/build/

# FORCE PyTorch to use C++14 to be compatible with CUDA 11.4 limit
export TORCH_CXX_FLAGS="-std=c++14"
unset LD_LIBRARY_PATH


python train_autodeeplab.py \
 --dataset cityscapes \
 --batch-size 6 \
 --workers 16 \
 --checkname cityscapes_search_cvar_lora \
 --alpha_epoch 20 \
 --filter_multiplier 8 \
 --resize 512 \
 --crop_size 321 \
 --lora_rank 16 \
 --lora_lr_multiplier 10.0 \
 --resume run/cityscapes/cityscapes_search_cvar_lora/experiment_2/checkpoint.pth.tar