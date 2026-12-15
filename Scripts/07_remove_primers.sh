#!/bin/bash
set -euo pipefail

qiime cutadapt trim-paired \
  --i-demultiplexed-sequences Results/demux-paired-end.qza \
  --p-front-f '^NNNNNNACTCCTACGGGAGGCAGCAG' \
  --p-front-r '^NNNNNNGGACTACHVGGGTWTCTAAT' \
  --p-error-rate 0.1 \
  --p-no-indels \
  --p-discard-untrimmed \
  --p-pair-filter any \
  --p-cores 4 \
  --o-trimmed-sequences Results/trimmed-paired-end.qza \
  --o-stats Results/cutadapt-stats.qza \
  --verbose

qiime demux summarize \
  --i-data Results/trimmed-paired-end.qza \
  --o-visualization Results/trimmed-summary.qzv
