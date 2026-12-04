#!/bin/bash
#SBATCH --time=18:15:00
#SBATCH --mem=20024      
#SBATCH --job-name=twist
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=4

python3 MotifCluster/MotifCluster.py cluster_and_merge -input chr6.bed -merge_switch on  -weight_switch on -output_folder twist_min8
python3 MotifCluster/MotifCluster.py  calculate_score -step1_folder twist_min8 -input_bed chr6.bed -input_result result.csv -input_middle result_middle.csv -weight_switch on -output_folder twist_min8

python3 MotifCluster/MotifCluster.py draw -step1_folder twist_min8 -inputbed chr6.bed -inputcsv result_draw.csv -method 1 -output_folder drawing_twist_min8 -start 48471983 -end 48473484
