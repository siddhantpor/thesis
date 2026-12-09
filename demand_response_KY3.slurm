#!/bin/bash
#SBATCH --job-name=appendix_island_PJM_formulation_KY3
#SBATCH --output=/home/sp5390/genx/GenX.jl/run_logs/genx_case_%j.out
#SBATCH --error=/home/sp5390/genx/GenX.jl/run_logs/genx_case_%j.err
#SBATCH --time=12:00:00
#SBATCH --mem=256G
#SBATCH --cpus-per-task=16
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --mail-user=sp5390@princeton.edu

export OMP_NUM_THREADS=${SLURM_CPUS_PER_TASK:-4}

echo "=========================================="
echo "Job ID: $SLURM_JOB_ID"
echo "Case: appendix_island_PJM_formulation_KY3"
echo "Case dir: /home/sp5390/genx/GenX.jl/example_systems/islanded_PJM_cases/appendix_island_PJM_formulation_KY3"
echo "Start time: $(date)"
echo "=========================================="

cd "/home/sp5390/genx/GenX.jl/example_systems/islanded_PJM_cases/appendix_island_PJM_formulation_KY3"
julia --project="/home/sp5390/genx/GenX.jl" Run.jl
exit_code=$?

echo ""
echo "=========================================="
echo "Exit code: $exit_code"
echo "End time: $(date)"
echo "=========================================="
exit $exit_code
