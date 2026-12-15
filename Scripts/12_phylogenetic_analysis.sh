#!/bin/bash
set -euo pipefail

qiime phylogeny align-to-tree-mafft-fasttree \
  --i-sequences Results/rep-seqs.qza \
  --p-n-threads 1 \
  --o-alignment Results/aligned-rep-seqs.qza \
  --o-masked-alignment Results/masked-aligned-rep-seqs.qza \
  --o-tree Results/unrooted-tree.qza \
  --o-rooted-tree Results/rooted-tree.qza \
  --verbose

qiime tools export \
  --input-path Results/rooted-tree.qza \
  --output-path Results/Phylogenetic_Tree

python Scripts/11_verify_tree.py | tee Results/Tree_Validation.txt
