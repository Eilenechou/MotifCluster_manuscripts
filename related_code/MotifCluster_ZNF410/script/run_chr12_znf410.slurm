#!/bin/bash
#SBATCH --time=18:15:00
#SBATCH --mem=20024      
#SBATCH --job-name=chr12
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=4

python3 MotifCluster/MotifCluster.py cluster_and_merge -input human_chr12_origin.bed -merge_switch on  -weight_switch on -output_folder example_output_step1_1

python3 MotifCluster/MotifCluster.py calculate_score -step1_folder example_output_step1_1 -input_bed human_chr12_origin.bed -input_result result.csv -input_middle result_middle.csv -weight_switch on -output_folder 
example_output_step1_1

python3 MotifCluster/MotifCluster.py draw -step1_folder example_output_step1_1 -inputbed human_chr12_origin.bed -inputcsv result_draw.csv -method 1 -output_folder drawing_f1_whole -start 6716500 -end 6724000
