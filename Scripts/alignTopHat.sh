#!/bin/bash
#SBATCH -p msc_appbio
#SBATCH --ntasks=2
#SBATCH --mem=16G
#SBATCH --time=12:00:00
#SBATCH -o /scratch/grp/msc_appbio/Group15Article6/logs/tophat_%j.out
#SBATCH -e /scratch/grp/msc_appbio/Group15Article6/logs/tophat_%j.err

echo "start of the pipeline"

baseDirectory="/scratch/grp/msc_appbio/Group15Article6/"
resultsDirectory="/scratch/grp/msc_appbio/Group15Article6/results/"$USER"/"

sample="$1"
run=$(awk -F'\t' -v s="$sample" '$1==s {print $5}' "$baseDirectory"raw/samples.tsv)
innerDist=$(awk -F'\t' -v s="$sample" '$1==s {print $8}' "$baseDirectory"raw/samples.tsv)
innerSd=$(awk -F'\t' -v s="$sample" '$1==s {print $9}' "$baseDirectory"raw/samples.tsv)

echo "sample $sample  run $run  inner-dist $innerDist  sd $innerSd"

singularity exec --bind "$resultsDirectory","$baseDirectory" \
  "$baseDirectory"containers/tophat.sif tophat2 \
  --num-threads 2 \
  --mate-inner-dist "$innerDist" \
  --mate-std-dev "$innerSd" \
  --output-dir "$resultsDirectory"tophat/"$sample" \
  "$baseDirectory"ref/R64 \
  "$baseDirectory"raw/"$run"_1.fastq.gz \
  "$baseDirectory"raw/"$run"_2.fastq.gz

echo "end of the pipeline"
