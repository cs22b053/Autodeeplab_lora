#!/bin/bash
#SBATCH --job-name=AutoDeepLab_Eval_Old
#SBATCH --output=eval_old_%j.out
#SBATCH --error=eval_old_%j.err
#SBATCH --partition=longq
#SBATCH --qos=longq
#SBATCH --gres=gpu:a100:1
#SBATCH --cpus-per-task=32
#SBATCH --mem=40000m
#SBATCH --time=4:00:00

module load anaconda/2023.03-1

eval "$(conda shell.bash hook)"
conda activate pytorch_gpu1
unset LD_LIBRARY_PATH

nvidia-smi

python -u evaluate.py \
  --dataset cityscapes \
  --net_arch /scratch/ajin/Autodeeplab/autodeeplab/run/cityscapes/cityscapes_search_run1/experiment_12/network_path.npy \
  --cell_arch /scratch/ajin/Autodeeplab/autodeeplab/run/cityscapes/cityscapes_search_run1/experiment_12/genotype.npy \
  --data_dir data_1_temp \
  --workers 32
  --filter_multiplier 32 \
  --epochs 4000
