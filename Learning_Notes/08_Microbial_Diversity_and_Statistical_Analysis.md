# Lesson 8: Microbial Diversity and Statistical Analysis

Date: December 16, 2026
BioProject: PRJNA911642

## Learning Objectives

- Understand sequencing-depth normalization.
- Interpret alpha rarefaction curves.
- Select an appropriate sampling depth.
- Calculate alpha and beta diversity metrics.
- Understand nonparametric statistical tests.
- Understand permutation-based community analysis.
- Interpret multiple-testing corrections.
- Calculate PERMANOVA effect sizes.
- Distinguish community location from dispersion.
- Interpret principal coordinate analysis.
- Avoid overstating biological conclusions.

## Input Dataset

Biological samples: 24
Experimental groups: NC, CON and BU
Samples per group: 8
Unique ASVs: 1,007
Total sequence observations: 530,199
Minimum sample depth: 14,197
Maximum sample depth: 36,892

Input feature table:
Results/feature-table.qza

Validated phylogenetic tree:
Results/rooted-tree.qza

## Alpha Rarefaction

Rarefaction subsamples sequences at defined depths
to assess the relationship between sequencing effort
and detectable microbial diversity.

Parameters:

- Minimum depth: 1,000
- Maximum depth: 30,000
- Sampling steps: 20
- Iterations: 10 per depth
- Metrics: Observed features, Shannon, Faith PD

Output:
Results/alpha-rarefaction.qzv

## Sampling Depth Selection

Selected depth: 13,210 sequences per sample.

This was the highest directly evaluated rarefaction
depth retaining all 24 samples.

At the next evaluated depth of 14,736,
one biological sample would be lost.

All 24 samples were retained.

Expected rarefied observations:
13,210 x 24 = 317,040

Rarefaction curves showed diminishing increases
in diversity at higher sequencing depths.

Rarefaction standardizes sequencing effort but
discards sequence observations.

The original unrarefied feature table was preserved.

## Core Diversity Analysis

QIIME 2 core-metrics-phylogenetic was used.

Sampling depth: 13,210
Processing jobs or threads: 4

Four alpha diversity metrics and four beta diversity
distance matrices were generated.

## Alpha Diversity Metrics

Observed ASVs:
Number of distinct sequence variants detected.

Shannon diversity:
Measures richness and relative abundance distribution.

Faith PD:
Measures represented phylogenetic branch lengths.

Pielou evenness:
Measures how evenly abundance is distributed.

## Alpha Diversity Results

Mean +/- standard deviation:

| Metric | NC | CON | BU |
|---|---:|---:|---:|
| Observed ASVs | 191.50 +/- 30.00 | 134.25 +/- 17.45 | 168.00 +/- 42.74 |
| Shannon | 5.695 +/- 0.457 | 4.968 +/- 0.442 | 5.590 +/- 0.524 |
| Faith PD | 13.711 +/- 1.410 | 11.228 +/- 0.883 | 13.255 +/- 2.304 |
| Evenness | 0.752 +/- 0.048 | 0.703 +/- 0.047 | 0.760 +/- 0.035 |

## Alpha Diversity Statistics

Kruskal-Wallis tests were performed.

| Metric | H | p-value | BH-adjusted p |
|---|---:|---:|---:|
| Observed ASVs | 9.088 | 0.0106 | 0.0323 |
| Shannon | 7.440 | 0.0242 | 0.0323 |
| Faith PD | 8.060 | 0.0178 | 0.0323 |
| Evenness | 6.020 | 0.0493 | 0.0493 |

All four overall tests were significant.

Pairwise FDR-adjusted q-values within metrics:

| Metric | NC-CON | CON-BU | NC-BU |
|---|---:|---:|---:|
| Observed ASVs | 0.00697 | 0.12434 | 0.29362 |
| Shannon | 0.03516 | 0.05354 | 0.67442 |
| Faith PD | 0.00697 | 0.11131 | 0.91636 |
| Evenness | 0.06900 | 0.06900 | 0.91636 |

DSS colitis reduced richness, Shannon diversity
and phylogenetic diversity.

Treatment produced numerical improvements,
but no CON-BU comparison reached adjusted
statistical significance.

Non-significant comparisons do not establish
equivalence or complete restoration.

## Beta Diversity Metrics

Bray-Curtis:
Abundance-based community dissimilarity.

Jaccard:
Presence-absence community dissimilarity.

Weighted UniFrac:
Abundance-weighted phylogenetic dissimilarity.

Unweighted UniFrac:
Presence-absence phylogenetic dissimilarity.

## PERMANOVA

Permutational multivariate analysis of variance
tests community differences between groups.

Grouping variable: group
Permutations: 999
Overall and pairwise comparisons performed.

## PERMDISP

Permutational analysis of multivariate dispersions
tests differences in within-group variability.

PERMDISP complements PERMANOVA because differences
in dispersion can influence PERMANOVA findings.

## Overall Beta Diversity Results

| Metric | PERMANOVA F | p | PERMDISP p |
|---|---:|---:|---:|
| Bray-Curtis | 3.7887 | 0.001 | 0.930 |
| Jaccard | 3.3473 | 0.001 | 0.822 |
| Weighted UniFrac | 4.2492 | 0.001 | 0.965 |
| Unweighted UniFrac | 4.8435 | 0.001 | 0.528 |

All overall PERMANOVA tests were significant.

No significant dispersion differences were detected.

## PERMANOVA Effect Size

For a one-factor PERMANOVA:

R2 = F * df_between /
     (F * df_between + df_within)

Between-group degrees of freedom: 2
Within-group degrees of freedom: 21

| Metric | Explained variation (%) |
|---|---:|
| Bray-Curtis | 26.52 |
| Jaccard | 24.17 |
| Weighted UniFrac | 28.81 |
| Unweighted UniFrac | 31.57 |

R2 is the proportion of distance-based variation
associated with experimental group membership.

## Pairwise PERMANOVA

FDR-adjusted q-values within each metric:

| Metric | NC-CON | CON-BU | NC-BU |
|---|---:|---:|---:|
| Bray-Curtis | 0.0015 | 0.0390 | 0.0015 |
| Jaccard | 0.0015 | 0.0110 | 0.0015 |
| Weighted UniFrac | 0.0030 | 0.0350 | 0.0105 |
| Unweighted UniFrac | 0.0030 | 0.0130 | 0.0030 |

Treatment-related differences remained significant
after correction across all 12 pairwise tests.

No pairwise PERMDISP comparisons were significant.

## Principal Coordinate Analysis

PCoA represents distances between microbial
communities using orthogonal coordinate axes.

Each plotted point represents one biological sample.

Actual coordinates were extracted from the four
PCoA artifacts and evaluated by experimental group.

| Metric | Axis 1 (%) | Axis 2 (%) | Axis 3 (%) |
|---|---:|---:|---:|
| Bray-Curtis | 23.30 | 10.43 | 9.48 |
| Jaccard | 19.88 | 8.62 | 6.02 |
| Weighted UniFrac | 37.13 | 18.71 | 13.82 |
| Unweighted UniFrac | 28.62 | 10.86 | 7.39 |

Weighted UniFrac captured 55.84% of variation
in its first two coordinates.

Healthy and DSS groups showed separation along
the first coordinate across all four metrics.

Treatment group centroids occupied intermediate
positions along the first coordinate.

Ordination is descriptive and does not replace
statistical hypothesis testing.

## Scientific Conclusions

DSS colitis was associated with reduced
microbial alpha diversity.

Treatment showed numerical alpha diversity recovery,
but pairwise treatment effects were not significant.

Community composition differed significantly
between DSS controls and treated mice.

The treated microbiome showed a partial shift
toward healthy controls, without complete recovery.

These observations do not establish causality,
functional recovery or absolute microbial abundance.

## Limitations

- Treatment assignments were inferred from sample names.
- Sample independence and cage effects require evaluation.
- Rarefaction introduces random subsampling variation.
- Exact random seeds were not specified in the workflow.
- Non-significant PERMDISP does not prove equal dispersion.
- PCoA axes capture only part of community variation.
- Individual taxa require differential abundance testing.

## Reproducibility

Scripts/13_diversity_analysis.sh

Numerical exports:
Results/Diversity_Exports/

Original QIIME 2 artifacts remain on local storage.

## Next Stage

Differential abundance analysis using the
original unrarefied ASV abundance table.

Export data for RStudio, phyloseq, vegan and ggplot2.
