#!/bin/bash

set -euo pipefail

DB="${1:-../CONTIGS.db}"

mkdir -p results

anvi-estimate-metabolism \
    -c "$DB" \
    -O results/SemiBin166 \
    --output-modes modules,module_steps \
    --include-zeros

echo "Metabolic pathway reconstruction completed."
