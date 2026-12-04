#!/bin/bash
#SBATCH --time=18:15:00          # Run time in hh:mm:ss
#SBATCH --mem=20024       # Minimum memory required per CPU (in megabytes)
#SBATCH --job-name=chr12
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=4


python3 MotifCluster/MotifCluster.py cluster_and_merge -input human_chr12_origin.bed -merge_switch on  -weight_switch on -output_folder example_output_step1_1
python3 MotifCluster/MotifCluster.py  calculate_score -step1_folder example_output_step1_1 -input_bed human_chr12_origin.bed -input_result result.csv -input_middle result_middle.csv -weight_switch on -output_folder example_output_step1_1

