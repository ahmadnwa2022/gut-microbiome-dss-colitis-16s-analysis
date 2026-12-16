#!/bin/bash
set -euo pipefail

qiime diversity alpha-rarefaction \
  --i-table Results/feature-table.qza \
  --i-phylogeny Results/rooted-tree.qza \
  --m-metadata-file Metadata/sample-metadata.tsv \
  --p-min-depth 1000 \
  --p-max-depth 30000 \
  --p-steps 20 \
  --p-iterations 10 \
  --p-metrics observed_features shannon faith_pd \
  --o-visualization Results/alpha-rarefaction.qzv

qiime diversity core-metrics-phylogenetic \
  --i-phylogeny Results/rooted-tree.qza \
  --i-table Results/feature-table.qza \
  --p-sampling-depth 13210 \
  --m-metadata-file Metadata/sample-metadata.tsv \
  --p-n-jobs-or-threads 4 \
  --output-dir Results/Core_Diversity

mkdir -p Results/Alpha_Diversity

for metric in observed_features shannon faith_pd evenness
do
    qiime diversity alpha-group-significance \
      --i-alpha-diversity Results/Core_Diversity/${metric}_vector.qza \
      --m-metadata-file Metadata/sample-metadata.tsv \
      --o-visualization Results/Alpha_Diversity/${metric}-significance.qzv
done

mkdir -p Results/Beta_Diversity

for metric in bray_curtis jaccard weighted_unifrac unweighted_unifrac
do
    for method in permanova permdisp
    do
        qiime diversity beta-group-significance \
          --i-distance-matrix Results/Core_Diversity/${metric}_distance_matrix.qza \
          --m-metadata-file Metadata/sample-metadata.tsv \
          --m-metadata-column group \
          --p-method "$method" \
          --p-permutations 999 \
          --p-pairwise \
          --o-visualization Results/Beta_Diversity/${metric}-${method}.qzv
    done
done
