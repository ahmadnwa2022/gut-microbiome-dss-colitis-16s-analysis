#!/bin/bash
set -euo pipefail

CLASSIFIER="${1:-$HOME/Microbiome/Databases/SILVA_144_SSURef_NR99_uniform_classifier_full-length.qza}"

qiime feature-classifier classify-sklearn \
  --i-classifier "$CLASSIFIER" \
  --i-reads Results/rep-seqs.qza \
  --p-confidence 0.7 \
  --p-n-jobs 1 \
  --p-reads-per-batch 100 \
  --p-read-orientation auto \
  --o-classification Results/taxonomy.qza \
  --verbose

qiime metadata tabulate \
  --m-input-file Results/taxonomy.qza \
  --o-visualization Results/taxonomy.qzv

qiime taxa barplot \
  --i-table Results/feature-table.qza \
  --i-taxonomy Results/taxonomy.qza \
  --m-metadata-file Metadata/sample-metadata.tsv \
  --o-visualization Results/taxa-bar-plots.qzv

qiime tools export \
  --input-path Results/taxonomy.qza \
  --output-path Results/Taxonomy

qiime tools export \
  --input-path Results/taxa-bar-plots.qzv \
  --output-path Results/Taxonomic_Composition
