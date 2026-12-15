#!/bin/bash
set -euo pipefail

qiime tools import \
  --type 'SampleData[PairedEndSequencesWithQuality]' \
  --input-path Metadata/manifest.tsv \
  --output-path Results/demux-paired-end.qza \
  --input-format PairedEndFastqManifestPhred33V2

qiime demux summarize \
  --i-data Results/demux-paired-end.qza \
  --o-visualization Results/demux-summary.qzv
