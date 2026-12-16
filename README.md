# SemiBin166_Research
Functional annotation and alternative acetate production pathway analysis of a bovine rumen MAG
## Raw Sequencing Data

The bovine rumen metagenomic sequencing data (RUM1) were obtained from the study by Stewart et al. (2019).

- BioSample: [SAMEA5383818](https://www.ebi.ac.uk/ena/browser/view/SAMEA5383818?show=reads)
- SRA Run: [ERR3211468](https://trace.ncbi.nlm.nih.gov/Traces/sra/?run=ERR3211468)
- BioProject: [PRJEB31266](https://www.ncbi.nlm.nih.gov/bioproject/PRJEB31266)
- Experiment: ERX3238995
- Sequencing platform: Illumina HiSeq 4000
- Library layout: Paired-end

## Repository Organization

- Scripts/: Original metagenomic bioinformatics pipeline scripts.
- Final project/: Functional annotation and targeted acetate metabolism scripts.
- Genome/: SemiBin166 metagenome-assembled genome.
- Results/: Functional annotations and metabolic pathway reconstruction outputs.

## Final Project Workflow

1. Run functional_annotation.sh to generate functional annotations and KEGG metabolic pathway reconstruction using Anvi'o version 9.
2. Run 02_acetate_metabolism.sh to identify target genes, calculate pathway completeness, identify missing pathway steps, and extract supporting annotations.

## Dataset Reference

Stewart, R.D., Auffret, M.D., Warr, A., Walker, A.W., Roehe, R., and Watson, M. 2019. Compendium of 4,941 rumen metagenome-assembled genomes for rumen microbiome biology and enzyme discovery. Nature Biotechnology, 37(8), 953–961.

https://doi.org/10.1038/s41587-019-0202-3
## Original Bioinformatics Pipeline

The following scripts were used to process bovine rumen
metagenomic sequencing data, recover metagenome-assembled
genomes (MAGs), and characterize their functional and
taxonomic properties.

| Step | Script | Description |
|---|---|---|
| 1 | `test1.sbatch` | Tested the SLURM environment and job submission. |
| 2 | `fastqc.sbatch.` | Assessed the quality of raw paired-end sequencing reads using FastQC. |
| 3 | `assembly.sbatch` | Assembled metagenomic sequencing reads into contigs using SPAdes and MEGAHIT. |
| 4 | `assembly1.sbatch` | Performed metagenomic assembly using SPAdes. |
| 5 | `quast1.sbatch` | Evaluated assembly quality, including contig lengths, N50, and total assembly size. |
| 6 | `mapping1.sbatch` | Mapped sequencing reads to assembled contigs using Bowtie2 and generated sorted and indexed BAM files using SAMtools. |
| 7 | `binning1.sbatch` | Recovered MAGs using MetaBAT2, CONCOCT, MaxBin2, and SemiBin2, followed by bin consolidation using DAS Tool. |
| 8 | `checkm2_1.sbatch` | Estimated MAG completeness and contamination using CheckM2. |
| 9 | `taxa1.sbatch` | Calculated genome relative abundance using CoverM and assigned taxonomy using GTDB-Tk. |
| 10 | `gtotree1.sbatch` | Constructed a phylogenetic tree using GToTree to investigate evolutionary relationships. |
| 11 | `pangenome.sbatch` | Performed comparative pangenomic analysis using Anvi'o. |
| 12 | `func_anno1.sbatch` | Generated initial functional annotations and metabolic pathway predictions for SemiBin166 using Anvi'o 9. |

The final independent research analysis was subsequently
performed using the scripts located in the Final project folder.

These scripts were designed for a SLURM-based computing
environment. Input paths, output directories, and database
locations must be adjusted before rerunning the pipeline.
