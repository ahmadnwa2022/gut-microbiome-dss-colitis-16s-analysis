# Lesson 7: ASV Quality Control and Phylogenetic Analysis

Date: December 15, 2026
BioProject: PRJNA911642

## Learning Objectives

- Evaluate ASV sequence lengths and abundance.
- Make evidence-based sequence filtering decisions.
- Understand multiple sequence alignment.
- Understand alignment masking.
- Understand phylogenetic tree inference.
- Distinguish rooted and unrooted trees.
- Validate phylogenetic tree identifiers.
- Understand phylogenetic diversity metrics.

## Input Dataset

Total biological samples: 24
Total ASVs: 1,007
Total sequence observations: 530,199

All ASVs were classified as Bacteria using SILVA 144.

## Final ASV Quality Assessment

Script:
Scripts/10_check_asv_quality.py

The script combined representative sequences,
taxonomy, classification confidence, abundance
and sample prevalence.

Output files:

Results/ASV_Quality_Control.tsv
Results/Short_ASVs.tsv

## Sequence Length Distribution

Total length range: 335 to 430 bp.

1,000 ASVs had lengths between 403 and 430 bp.
Seven ASVs had lengths between 335 and 345 bp.

The seven short ASVs accounted for only
14 sequence observations, equivalent to
approximately 0.00264% of total observations.

## Taxonomy of Short ASVs

| Genus | Length | Frequency |
|---|---:|---:|
| Faecalibaculum | 335 | 4 |
| Bacteroides | 345 | 2 |
| Bacteroides | 345 | 2 |
| Parabacteroides | 345 | 2 |
| Lepagella | 339 | 2 |
| Oscillibacter--other | 339 | 1 |
| Oscillibacter--other | 339 | 1 |

## Scientific Filtering Decision

Retain all 1,007 ASVs for the primary analysis.

The short ASVs were assigned bacterial taxonomy.
Sequence length alone was insufficient evidence
to justify their exclusion.

Their effect on abundance-weighted metrics is
expected to be small because of low abundance.

However, presence-absence and phylogenetic metrics
may be sensitive to rare ASVs.

A sensitivity analysis excluding the seven short
ASVs may be performed later.

## Multiple Sequence Alignment

Software: MAFFT

Multiple sequence alignment identifies homologous
nucleotide positions across representative sequences.

Input:
Results/rep-seqs.qza

Output:
Results/aligned-rep-seqs.qza

## Alignment Masking

Alignment masking removes columns according to
gap and conservation criteria.

The objective is to reduce potentially uninformative
or poorly aligned positions before tree inference.

Output:
Results/masked-aligned-rep-seqs.qza

## Phylogenetic Tree Construction

Software: FastTree

FastTree uses approximate maximum-likelihood
methods to infer evolutionary relationships.

Processing threads: 1

Actual FastTree results:

- Input ASVs: 1,007
- Unique alignment patterns: 969
- Log-likelihood: -49223.572
- Bad splits: 2/966
- Worst delta log-likelihood: 7.773
- FastTree runtime: 5.84 seconds

The runtime represents FastTree inference,
not the entire QIIME 2 pipeline.

Identical masked alignment patterns can occur
among distinct ASVs.

The reduced number of unique alignment patterns
did not result in missing ASV identifiers.

The bad-splits message is an optimization
diagnostic, not a failed analysis.

## Rooted and Unrooted Trees

An unrooted tree describes evolutionary
relationships without specifying a root.

Midpoint rooting places the root midway along
the longest tip-to-tip path.

Midpoint rooting provides a practical root for
phylogenetic diversity calculations, but does
not establish the true evolutionary ancestor.

Output files:

Results/unrooted-tree.qza
Results/rooted-tree.qza

## Tree Export

The rooted tree was exported in Newick format:

Results/Phylogenetic_Tree/tree.nwk

Newick is a standard text-based format for
representing phylogenetic trees and branch lengths.

This file can be imported into R using ape,
phyloseq and related packages.

## Tree Validation

Script:
Scripts/11_verify_tree.py

Actual results:

| Parameter | Result |
|---|---:|
| Expected ASVs | 1007 |
| Tree tips | 1007 |
| Unique tree identifiers | 1007 |
| Missing ASVs | 0 |
| Unexpected identifiers | 0 |
| Root children | 2 |

Validation status: PASS

Every representative ASV was present in the tree.

Validation output:
Results/Tree_Validation.txt

## Applications to Microbial Diversity

Faith's phylogenetic diversity:
Measures the total phylogenetic branch length
represented by features in a sample.

Unweighted UniFrac:
Measures phylogenetic differences between
communities using presence and absence.

Weighted UniFrac:
Measures phylogenetic differences between
communities while incorporating relative abundance.

Shannon diversity and Bray-Curtis dissimilarity
do not require a phylogenetic tree.

## Limitations

The tree is inferred from partial 16S rRNA
amplicons rather than complete genomes.

Midpoint rooting and approximate maximum-likelihood
inference have methodological limitations.

Identifier validation confirms completeness
but does not prove evolutionary accuracy.

## Reproducibility

Scripts/10_check_asv_quality.py
Scripts/11_verify_tree.py
Scripts/12_phylogenetic_analysis.sh

## References

MAFFT:
https://mafft.cbrc.jp/alignment/software/

FastTree:
https://doi.org/10.1371/journal.pone.0009490

## Next Stage

Alpha rarefaction analysis.
Selection of appropriate sampling depth.
Alpha and beta diversity analysis.
Statistical comparisons between treatment groups.
