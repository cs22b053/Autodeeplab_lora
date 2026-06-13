#!/bin/bash
#SBATCH --job-name=AutoDeepLab_Eval
#SBATCH --output=eval_%j.out
#SBATCH --error=eval_%j.err
#SBATCH --partition=longq
#SBATCH --qos=longq
#SBATCH --gres=gpu:a100:1
#SBATCH --mem=40000m
#SBATCH --time=4:00:00

module load anaconda/2023.03-1

eval "$(conda shell.bash hook)"
conda activate pytorch_gpu1
unset LD_LIBRARY_PATH

nvidia-smi

python -u evaluate.py \
  --dataset cityscapes \
  --net_arch /scratch/ajin/Autodeeplab/modified/run/cityscapes/cityscapes_search_cvar_lora/experiment_4/network_path.npy \
  --cell_arch /scratch/ajin/Autodeeplab/modified/run/cityscapes/cityscapes_search_cvar_lora/experiment_4/genotype.npy \
  --exp cvar_lora_retrain \
  --filter_multiplier 32 \
  --epochs 600 \
  --data_dir data_temp
