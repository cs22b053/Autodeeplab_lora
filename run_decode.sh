#!/bin/bash
#SBATCH --job-name=Auto
#SBATCH --output=sim_%j.out
#SBATCH --error=sim_%j.err
#SBATCH --partition=longq
#SBATCH --qos=longq
#SBATCH --gres=gpu:a100:1
#SBATCH --mem=40000m
#SBATCH --time=24:00:00

module load anaconda/2023.03-1

eval "$(conda shell.bash hook)"
conda activate pytorch_gpu1
#export LD_LIBRARY_PATH=$CONDA_PREFIX/lib:$LD_LIBRARY_PATH

nvidia-smi

python decode_autodeeplab.py --dataset cityscapes --resume /scratch/ajin/Autodeeplab/modified/run/cityscapes/cityscapes_search_cvar_lora/experiment_4/checkpoint.pth.tar