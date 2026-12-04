#!/bin/bash
#SBATCH --time=18:15:00          # Run time in hh:mm:ss
#SBATCH --mem=20024       # Minimum memory required per CPU (in megabytes)
#SBATCH --job-name=axin18
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=4


python3 MotifCluster/MotifCluster.py cluster_and_merge -input chr16.bed -merge_switch on  -weight_switch on -min_samples 18 -output_folder axin_min18

python3 MotifCluster/MotifCluster.py  calculate_score -step1_folder axin_min18 -input_bed chr16.bed -input_result result.csv -input_middle result_middle.csv -weight_switch on -output_folder axin_min18

python3 MotifCluster/MotifCluster.py draw -step1_folder axin_min18 -inputbed chr16.bed -inputcsv result_draw.csv -method 1 -output_folder drawing_axin_min18 -start 396000 -end 403676
