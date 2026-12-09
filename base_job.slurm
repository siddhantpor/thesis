#!/bin/bash
#SBATCH --job-name=laura_PJM_Baseline_Example
#SBATCH --output=/home/sp5390/genx/GenX.jl/run_logs/genx_case_%j.out
#SBATCH --error=/home/sp5390/genx/GenX.jl/run_logs/genx_case_%j.err
#SBATCH --time=12:00:00
#SBATCH --mem=256G
#SBATCH --cpus-per-task=4
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --mail-user=sp5390@princeton.edu

export OMP_NUM_THREADS=${SLURM_CPUS_PER_TASK:-4}

echo "=========================================="
echo "Job ID: $SLURM_JOB_ID"
echo "Case: laura_PJM_Baseline_Example"
echo "Case dir: /home/sp5390/genx/GenX.jl/example_systems/laura_PJM_Baseline_Example"
echo "Start time: $(date)"
echo "=========================================="

cd "/home/sp5390/genx/GenX.jl/example_systems/laura_PJM_Baseline_Example"
julia --project="/home/sp5390/genx/GenX.jl" Run.jl
exit_code=$?

echo ""
echo "=========================================="
echo "Exit code: $exit_code"
echo "End time: $(date)"
echo "=========================================="
exit $exit_code

