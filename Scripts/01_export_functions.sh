#!/bin/bash

set -euo pipefail

# Input: previously annotated SemiBin_166 database
# Output: functional annotation table

DB="${1:-../CONTIGS.db}"

mkdir -p results

anvi-export-functions \
    -c "$DB" \
    -o results/functions.txt

echo "Functional annotation export completed."
