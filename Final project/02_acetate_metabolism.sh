#!/bin/bash

set -eo pipefail

# 1 - Configure Paths

OUTPUT_DIR=$HOME/scratch/09_ANVIO/FINAL_RESEARCH/RESULTS

FUNCTIONS=$OUTPUT_DIR/functions.txt

MODULES=$OUTPUT_DIR/SemiBin166_modules.txt

MODULE_STEPS=$OUTPUT_DIR/SemiBin166_module_steps.txt

# 2 - Verify Input Files

ls -lh "$FUNCTIONS" "$MODULES" "$MODULE_STEPS"

# 3 - Research Analysis

## Step 1 - Identify target acetate metabolism genes

awk -F '\t' 'NR==1 || ($2=="KOfam" && $3 ~ /^(K00873|K12406|K01006|K03737|K00625|K13788|K15024|K00925|K24012|K01905|K22224)$/)' "$FUNCTIONS" > "$OUTPUT_DIR/target_genes.tsv"

## Step 2 - Calculate pathway completeness

awk -F '\t' 'BEGIN {OFS="\t"; print "KEGG_Module","Pathway","Completeness_Percent"} NR>1 && $1 ~ /^(M00001|M00002|M00003|M00307|M00009|M00004|M00007|M00579)$/ {printf "%s\t%s\t%.2f\n",$1,$3,$8*100}' "$MODULES" > "$OUTPUT_DIR/pathway_completeness.tsv"

## Step 3 - Identify missing pathway steps

awk -F '\t' 'NR==1 || ($1 ~ /^(M00001|M00002|M00307|M00579)$/ && $7 < 1)' "$MODULE_STEPS" > "$OUTPUT_DIR/missing_steps.tsv"

## Step 4 - Extract supporting functional annotations

awk -F '\t' 'FILENAME==ARGV[1] {if (FNR>1) ids[$1]=1; next} FNR==1 || ($1 in ids)' "$OUTPUT_DIR/target_genes.tsv" "$FUNCTIONS" > "$OUTPUT_DIR/verified_gene_annotations.tsv"














