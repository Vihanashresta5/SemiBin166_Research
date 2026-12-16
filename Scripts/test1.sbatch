#!/bin/bash
#SBATCH --job-name=test1
#SBATCH --nodelist=bioinfo1         # Change this to your actual number!
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=Vihana.shresta1e@marist.edu
#SBATCH --nodes=1                   # One node per task
#SBATCH --ntasks=1                  # One task per job
#SBATCH --cpus-per-task=1          # How many cores to request
#SBATCH --time=1:00:00             # Time alloted to allow script to run
#SBATCH -e test1.err
#SBATCH -o test1.out

# 1 - Load any necessary conda environments

source ~/miniconda3/bin/activate anvio-9

# 2 - Configure Paths [CHANGE THESE!!!]

# none for this example, carry on!

# 3 - Pipeline

sleep 60
echo "This text was printed after waiting 1 minute."
