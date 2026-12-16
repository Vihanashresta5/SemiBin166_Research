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
