#!/bin/bash
#SBATCH --time=18:15:00          # Run time in hh:mm:ss
#SBATCH --mem=20024       # Minimum memory required per CPU (in megabytes)
#SBATCH --job-name=simu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=4

python3 MotifCluster/MotifCluster.py cluster_and_merge -input simulation_compare_chr12.bed -merge_switch on  -weight_switch on -output_folder simulation
python3 MotifCluster/MotifCluster.py  calculate_score -step1_folder simulation -input_bed simulation_compare_chr12.bed  -input_result result.csv -input_middle result_middle.csv -weight_switch on -output_folder simulation
