#!/bin/bash
#SBATCH --job-name=AutoDeepLab
#SBATCH --output=sim_%j.out
#SBATCH --error=sim_%j.err
#SBATCH --partition=longq
#SBATCH --qos=longq
#SBATCH --gres=gpu:a100:1
#SBATCH --cpus-per-task=48
#SBATCH --mem=80000m
#SBATCH --time=48:00:00

module load anaconda/2023.03-1

eval "$(conda shell.bash hook)"
conda activate pytorch_gpu1
#export LD_LIBRARY_PATH=$CONDA_PREFIX/lib:$LD_LIBRARY_PATH

unset LD_LIBRARY_PATH
nvidia-smi

python -u train.py \
  --dataset cityscapes \
  --net_arch /scratch/ajin/Autodeeplab/modified/run/cityscapes/cityscapes_search_cvar_lora/experiment_4/network_path.npy \
  --cell_arch /scratch/ajin/Autodeeplab/modified/run/cityscapes/cityscapes_search_cvar_lora/experiment_4/genotype.npy \
  --exp cvar_lora_retrain \
  --resume latest \
  --batch_size 16 \
  --workers 32 \
  --filter_multiplier 32 \
  --base_lr 0.05 \
  --epochs 600