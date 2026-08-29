#!/bin/bash
#SBATCH --job-name=gpujob
#SBATCH --gres=gpu:nv:1
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=00:10:00
#SBATCH --output=%x-%j.out
#SBATCH --error=%x-%j.err

set -euo pipefail

cd "$SLURM_SUBMIT_DIR"

if [ -f ".venv/bin/activate" ]; then
  source .venv/bin/activate
fi

python 3dgs_renderer_v3.py "$@"
