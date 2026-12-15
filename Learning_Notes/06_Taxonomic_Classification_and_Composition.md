# Lesson 6: Taxonomic Classification and Microbial Composition

Date: December 15, 2026
BioProject: PRJNA911642

## Learning Objectives

- Understand reference-based taxonomic classification.
- Understand classification confidence.
- Distinguish ASVs from bacterial species.
- Recognize database-specific taxonomic hierarchies.
- Calculate relative abundance.
- Interpret microbiome composition.
- Identify potential non-target sequences.
- Distinguish descriptive findings from statistical evidence.

## Reference Database

SILVA release: 144
Reference collection: SSURef NR99
Classifier: Full-length, uniform classifier
Method: QIIME 2 classify-sklearn

Classifier filename:
SILVA_144_SSURef_NR99_uniform_classifier_full-length.qza

## Classification Parameters

Confidence threshold: 0.7
Number of jobs: 1
Reads per batch: 100
Read orientation: auto

One job and a small batch size were selected to
reduce memory pressure on the local workstation.

Classification completed successfully.

## ASV Sequence Length Assessment

Total ASVs: 1,007
Sequence length range: 335 to 430 bp
Most common length: 404 bp
ASVs at 404 bp: 250

1,000 ASVs had lengths of 403 to 430 bp.
Seven ASVs had lengths of 335 to 345 bp.

Short ASVs require taxonomic examination before
any exclusion decision.

## Actual Taxonomic Classification Results

| Rank | ASVs with assignments |
|---|---:|
| Domain | 1007 |
| Kingdom | 1004 |
| Phylum | 1004 |
| Class | 1004 |
| Order | 1004 |
| Family | 987 |
| Genus | 718 |
| Species | 0 |

Mean classification confidence: 0.956347
Median classification confidence: 0.998369
Minimum classification confidence: 0.701871

837 ASVs had confidence values of at least 0.90.

Classifier confidence is not equivalent to
experimentally verified taxonomic identity.

## Important SILVA 144 Taxonomic Hierarchy

The classifier includes a kingdom rank.

Level 1: Domain
Level 2: Kingdom
Level 3: Phylum
Level 4: Class
Level 5: Order
Level 6: Family
Level 7: Genus

This differs from commonly used older databases.

Use Level 3 for phylum-level analysis.
Use Level 7 for genus-level analysis.

## Relative Abundance Calculation

Relative abundance (%) =
Taxon sequence count / Total sample count x 100

Relative abundance was calculated independently
for each biological sample.

Group values are arithmetic means across eight
samples, giving each sample equal weight.

## Phylum-Level Results

| Phylum | NC (%) | CON (%) | BU (%) |
|---|---:|---:|---:|
| Clostridiota | 22.05 | 50.52 | 33.03 |
| Bacteroidota | 36.05 | 15.80 | 27.52 |
| Bacillota | 22.11 | 4.34 | 9.85 |
| Mycoplasmatota | 10.03 | 10.74 | 14.85 |
| Pseudomonadota | 0.80 | 12.69 | 4.44 |
| Verrucomicrobiota | 4.11 | 1.43 | 4.27 |
| Actinomycetota | 1.71 | 0.79 | 4.53 |
| Desulfovibrionota | 2.27 | 1.42 | 0.44 |

Database-specific taxonomic names were preserved.

## Genus-Level Results

| Genus | NC (%) | CON (%) | BU (%) |
|---|---:|---:|---:|
| Bacteroides | 0.48 | 8.95 | 10.16 |
| Akkermansia | 4.11 | 1.43 | 4.27 |
| Escherichia-Shigella | 0.00 | 6.33 | 2.36 |
| Lactobacillus--other | 12.94 | 0.54 | 1.73 |
| Dubosiella | 2.03 | 1.03 | 6.66 |
| Turicibacter | 3.70 | 8.45 | 6.35 |
| Fusimonas | 6.74 | 7.98 | 6.43 |
| Lepagella | 8.97 | 1.56 | 4.25 |

## Preliminary Biological Interpretation

DSS colitis was associated with shifts in
bacterial community composition.

Several taxa shifted toward the healthy-control
profile following Bacteroides uniformis treatment.

Akkermansia showed a descriptive recovery.

Escherichia-Shigella showed lower relative
abundance following treatment than in DSS controls.

These observations require statistical testing.

Relative abundance does not establish absolute
bacterial abundance, causality or metabolic activity.

## Taxonomic Quality Control

All 1,007 ASVs were classified as Bacteria.

No chloroplast or mitochondrial assignments
were detected.

289 ASVs lacked genus-level assignments,
accounting for 111,660 sequence observations.

The database also includes ambiguous or provisional
genus labels, which should be interpreted cautiously.

Seven Cyanobacteriota ASVs accounted for 308
sequence observations and were not classified
as chloroplasts.

No taxonomic filtering was performed at this stage.

## Limitations

No species-level assignments were returned.

Bacteroides uniformis cannot be specifically
identified from these classification results.

Short ASV identities remain to be investigated.

Statistical significance has not been established.

Treatment assignments remain based on the
previously documented metadata inference.

## Output Files

Results/taxonomy.qza
Results/taxonomy.qzv
Results/taxa-bar-plots.qzv
Results/Taxonomy/taxonomy.tsv
Results/Taxonomic_Composition/level-*.csv

## Reproducibility

Scripts/09_taxonomic_classification.sh

## Next Stage

- Examine unusually short ASVs.
- Finalize feature-table quality control.
- Construct a phylogenetic tree.
- Generate alpha rarefaction curves.
- Perform alpha and beta diversity analysis.
- Conduct differential abundance testing.
