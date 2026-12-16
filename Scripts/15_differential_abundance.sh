#!/bin/bash
set -euo pipefail

BASE="Results/Differential_Abundance"

mkdir -p "$BASE"

# Generate genus-level abundance table
qiime taxa collapse \
  --i-table Results/feature-table.qza \
  --i-taxonomy Results/taxonomy.qza \
  --p-level 7 \
  --o-collapsed-table "$BASE/genus-table.qza"

# Run genus-level and ASV-level models
for level in genus asv
do
    if [ "$level" = "genus" ]; then
        table="$BASE/genus-table.qza"
    else
        table="Results/feature-table.qza"
    fi

    for reference in CON NC
    do
        qiime composition ancombc2 \
          --i-table "$table" \
          --m-metadata-file Metadata/sample-metadata.tsv \
          --p-fixed-effects-formula group \
          --p-reference-levels "group::$reference" \
          --p-p-adjust-method BH \
          --p-prevalence-cutoff 0.1 \
          --p-alpha 0.05 \
          --p-diff-robust \
          --p-num-processes 1 \
          --o-ancombc2-output "$BASE/${level}-ancombc2-${reference}.qza" \
          --verbose

        if [ "$level" = "genus" ]; then
            if [ "$reference" = "CON" ]; then
                folder="Genus_ANCOMBC2"
            else
                folder="Genus_ANCOMBC2_NC"
            fi
        else
            folder="ASV_ANCOMBC2_${reference}"
        fi

        qiime tools export \
          --input-path "$BASE/${level}-ancombc2-${reference}.qza" \
          --output-path "$BASE/$folder"
    done
done

python Scripts/14_combine_ancombc2_results.py
