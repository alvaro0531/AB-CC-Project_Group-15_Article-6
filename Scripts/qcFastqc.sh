#!/bin/bash
#SBATCH -p msc_appbio
#SBATCH --ntasks=2
#SBATCH --mem=8G
#SBATCH --time=02:00:00
#SBATCH -J qcFastqc
#SBATCH -o /scratch/grp/msc_appbio/Group15Article6/logs/fastqc_%j.out
#SBATCH -e /scratch/grp/msc_appbio/Group15Article6/logs/fastqc_%j.err

echo "start of the pipeline"

baseDirectory="/scratch/grp/msc_appbio/Group15Article6/"
resultsDirectory="/scratch/grp/msc_appbio/Group15Article6/results/"$USER"/"

mkdir -p "$resultsDirectory"fastqc

singularity exec --bind "$resultsDirectory","$baseDirectory" \
  "$baseDirectory"containers/fastqc.sif fastqc \
  --threads 2 \
  --outdir "$resultsDirectory"fastqc \
  "$baseDirectory"raw/*.fastq.gz

echo "end of the pipeline"
