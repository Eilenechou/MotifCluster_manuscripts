#!/bin/bash
#SBATCH --time=18:15:00          # Run time in hh:mm:ss
#SBATCH --mem=20024       # Minimum memory required per CPU (in megabytes)
#SBATCH --job-name=egr1
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=4
#SBATCH --partition=batch

python3 MotifCluster/MotifCluster.py cluster_and_merge -input chr7.bed -merge_switch on  -weight_switch on -output_folder egr1_output
python3 MotifCluster/MotifCluster.py  calculate_score -step1_folder egr1_output -input_bed chr7.bed -input_result result.csv -input_middle result_middle.csv -weight_switch on -output_folder egr1_output
#python3 MotifCluster/MotifCluster.py draw -step1_folder egr1_output -inputbed chr7.bed -inputcsv result_draw.csv -method 1 -output_folder drawing_egr1_output -start 100100000  -end 100103000
