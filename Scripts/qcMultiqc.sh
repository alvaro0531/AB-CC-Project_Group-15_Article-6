#!/bin/bash
#SBATCH -p msc_appbio
#SBATCH --ntasks=2
#SBATCH --mem=4G
#SBATCH --time=00:30:00
#SBATCH -J qcMultiqc
#SBATCH -o /scratch/grp/msc_appbio/Group15Article6/logs/multiqc_%j.out
#SBATCH -e /scratch/grp/msc_appbio/Group15Article6/logs/multiqc_%j.err

echo "start of the pipeline"

baseDirectory="/scratch/grp/msc_appbio/Group15Article6/"
resultsDirectory="/scratch/grp/msc_appbio/Group15Article6/results/"$USER"/"

singularity exec --bind "$resultsDirectory","$baseDirectory" \
  "$baseDirectory"containers/multiqc.sif multiqc \
  --outdir "$resultsDirectory"multiqc \
  "$resultsDirectory"fastqc

echo "end of the pipeline"
