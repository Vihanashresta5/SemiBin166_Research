#!/bin/bash
#SBATCH --job-name=anvio_functional_annotation
#SBATCH --nodelist=bioinfo1
#SBATCH --mail-type=END,FAIL
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --time=6:00:00
#SBATCH -e func_anno.err
#SBATCH -o func_anno.out

set -eo pipefail

# 1 - Load any necessary conda environments

source ~/miniconda3/bin/activate anvio-9

# 2 - Configure Paths

GENOME=$HOME/scratch/09_ANVIO/SemiBin166.fa

OUTPUT_DIR=$HOME/scratch/09_ANVIO/FINAL_RESEARCH/RESULTS

R1=$HOME/scratch/00_RAW_FILES/RUM1_R1.fastq.gz

R2=$HOME/scratch/00_RAW_FILES/RUM1_R2.fastq.gz

SAMPLE=SemiBin166

mkdir "$OUTPUT_DIR"

# 3 - Pipeline

## Step 1 - Making a Contigs Database

bowtie2-build $GENOME $OUTPUT_DIR/assembly

bowtie2 -x $OUTPUT_DIR/assembly -q -1 $R1 -2 $R2 --no-unal -S $OUTPUT_DIR/${SAMPLE}.sam

samtools view -b -o $OUTPUT_DIR/${SAMPLE}_raw.bam $OUTPUT_DIR/${SAMPLE}.sam

samtools sort -o $OUTPUT_DIR/${SAMPLE}.bam $OUTPUT_DIR/${SAMPLE}_raw.bam

samtools index $OUTPUT_DIR/${SAMPLE}.bam

rm $OUTPUT_DIR/${SAMPLE}.sam
rm $OUTPUT_DIR/${SAMPLE}_raw.bam

BAM_FILE=$OUTPUT_DIR/${SAMPLE}.bam

CONTIGS_DB=$OUTPUT_DIR/CONTIGS.db

PROFILE_OUT=$OUTPUT_DIR/${SAMPLE}_PROFILE

KEGG=/mnt/classroom_shared/conda/anvio-9/lib/python3.10/site-packages/anvio/data/misc/KEGG

LOCAL_KEGG=/home/$USER/KEGG_DB

mkdir -p $LOCAL_KEGG && cp -r $KEGG/* $LOCAL_KEGG/

anvi-gen-contigs-database -f $GENOME -o $CONTIGS_DB -n "$SAMPLE"

anvi-run-hmms -c $CONTIGS_DB -T $SLURM_CPUS_PER_TASK

anvi-run-ncbi-cogs -c $CONTIGS_DB -T $SLURM_CPUS_PER_TASK

anvi-run-kegg-kofams -c $CONTIGS_DB -T $SLURM_CPUS_PER_TASK --kegg-data-dir $LOCAL_KEGG

anvi-run-pfams -c $CONTIGS_DB -T $SLURM_CPUS_PER_TASK

anvi-profile -i $BAM_FILE \
-c $CONTIGS_DB \
-o $PROFILE_OUT \
--sample-name $SAMPLE \
-T $SLURM_CPUS_PER_TASK

## Step 2 - Generating the functional annotation files

anvi-export-gene-calls -c $CONTIGS_DB -o $OUTPUT_DIR/gene_calls_with_AA_seqs.txt --gene-caller pyrodigal-gv

anvi-export-functions -c $CONTIGS_DB -o $OUTPUT_DIR/functions.txt

anvi-estimate-metabolism \
-c $CONTIGS_DB \
--kegg-data-dir $LOCAL_KEGG \
-O $OUTPUT_DIR/SemiBin166 \
--output-modes modules,module_steps \
--include-zeros

anvi-script-add-default-collection -c $CONTIGS_DB -p $PROFILE_OUT/PROFILE.db

anvi-summarize -c $CONTIGS_DB -p $PROFILE_OUT/PROFILE.db -C DEFAULT -o $OUTPUT_DIR/SUMMARY

cp $OUTPUT_DIR/SUMMARY/bin_by_bin/EVERYTHING/EVERYTHING-gene_calls.txt $OUTPUT_DIR/${SAMPLE}_gene_calls.txt
