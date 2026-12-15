#!/bin/bash
set -euo pipefail

qiime dada2 denoise-paired \
  --i-demultiplexed-seqs Results/trimmed-paired-end.qza \
  --p-trunc-len-f 260 \
  --p-trunc-len-r 200 \
  --p-trim-left-f 0 \
  --p-trim-left-r 0 \
  --p-max-ee-f 2 \
  --p-max-ee-r 2 \
  --p-trunc-q 2 \
  --p-min-overlap 12 \
  --p-chimera-method consensus \
  --p-n-threads 4 \
  --o-table Results/feature-table.qza \
  --o-representative-sequences Results/rep-seqs.qza \
  --o-denoising-stats Results/denoising-stats.qza \
  --o-base-transition-stats Results/base-transition-stats.qza \
  --verbose

qiime metadata tabulate \
  --m-input-file Results/denoising-stats.qza \
  --o-visualization Results/denoising-stats.qzv

qiime feature-table summarize \
  --i-table Results/feature-table.qza \
  --m-metadata-file Metadata/sample-metadata.tsv \
  --o-feature-frequencies Results/feature-frequencies.qza \
  --o-sample-frequencies Results/sample-frequencies.qza \
  --o-summary Results/feature-table-summary.qzv

qiime feature-table tabulate-seqs \
  --i-data Results/rep-seqs.qza \
  --o-visualization Results/rep-seqs.qzv
