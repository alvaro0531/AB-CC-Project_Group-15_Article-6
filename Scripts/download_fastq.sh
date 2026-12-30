#!/bin/bash
#SBATCH -p msc_appbio
#SBATCH --ntasks=2
#SBATCH --mem=4G
#SBATCH --time=08:00:00
#SBATCH -J dl_fastq
#SBATCH -o /scratch/grp/msc_appbio/Group15Article6/logs/download_%j.out
#SBATCH -e /scratch/grp/msc_appbio/Group15Article6/logs/download_%j.err

BASE=/scratch/grp/msc_appbio/Group15Article6

cd $BASE/raw

wget --retry-connrefused --tries=20 --waitretry=10 -c -i fastq_urls_https.txt

echo "Finished at $(date)"

ls -lh $BASE/raw/*.fastq.gz | wc -l
