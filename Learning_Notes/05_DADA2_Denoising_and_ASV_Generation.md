# Lesson 5: DADA2 Denoising and ASV Generation

Date: December 15, 2026
BioProject: PRJNA911642

## Learning Objectives

- Understand sequencing error models.
- Understand expected-error filtering.
- Distinguish ASVs from OTUs.
- Understand paired-end sequence merging.
- Understand chimera formation and removal.
- Interpret DADA2 processing statistics.
- Evaluate sample-specific sequencing depth.

## Software and Computing Environment

QIIME 2 / Rachis: 2026.10.1
DADA2 plugin: 2026.10.1
Python: 3.12.16
Operating system: Ubuntu WSL2
Processing threads: 4

Execution started: 17:02:30
Execution completed: 17:39:38
Runtime: 37 minutes and 8 seconds.

Runtime and software versions were verified
from the embedded QIIME 2 provenance.

## Input Data

Results/trimmed-paired-end.qza

Biological samples: 24
Primer-trimmed read pairs: 1,035,639

## DADA2 Processing Parameters

Forward truncation: 260 bp
Reverse truncation: 200 bp
Forward trim-left: 0
Reverse trim-left: 0
Maximum expected errors: 2 per direction
Truncation quality: Q2
Minimum overlap: 12 bp
Maximum merging mismatches: 0
Pooling method: independent
Chimera removal: consensus
Processing threads: 4

Truncation lengths were selected from the
post-Cutadapt positional quality profiles.

## Quality Filtering

DADA2 calculates expected errors using
the quality scores of individual nucleotides.

Expected errors are calculated as:

EE = sum(10^(-Q/10))

Reads exceeding the specified expected-error
threshold are excluded.

## Error Learning

Forward reads: 882,563
Forward bases: 229,466,380

Reverse reads: 882,563
Reverse bases: 176,512,600

DADA2 learns nucleotide transition probabilities
as a function of sequencing quality.

This demonstrates the importance of retrieving
detailed sequencing quality information from NCBI.

## Dereplication and Denoising

Identical sequencing reads are collapsed during
dereplication while preserving their abundances.

DADA2 uses learned error probabilities to distinguish
inferred biological variants from sequencing errors.

## Paired-End Merging

Forward and reverse reads are combined using
their overlapping nucleotide sequences.

Excessive quality truncation can reduce overlap
and prevent successful merging.

Our minimum required overlap was 12 nucleotides.

## Chimera Removal

Chimeras are artificial recombinant amplicons
that may arise during PCR amplification.

DADA2 used the consensus chimera detection method.

## Actual Processing Results

| Stage | Read pairs or sequences |
|---|---:|
| Original raw read pairs | 1,255,388 |
| After Cutadapt | 1,035,639 |
| Quality filtered | 882,563 |
| Denoised | 843,737 |
| Merged | 726,672 |
| Non-chimeric | 530,199 |

Quality filtering retention: 85.22%
Denoising retention: 95.60%
Merging retention: 86.13%
Chimera removal retention: 72.96%

Each percentage is relative to the preceding stage.

Overall retention from raw reads: 42.23%
Overall retention from DADA2 input: 51.20%

Chimera removal accounted for the largest
absolute read loss within DADA2.

## ASV Results

Total unique ASVs: 1,007
Total observations: 530,199
Samples retained: 24 of 24

Minimum sample depth: 14,197
Maximum sample depth: 36,892
Mean sample depth: 22,091.625
Median sample depth: 21,342.5

Lowest-depth sample: SRR22803373
Highest-depth sample: SRR22803368

Most abundant ASV frequency: 32,006
Median ASV frequency: 60
Singleton ASVs: 13
ASVs present in all samples: 1

Top 10 ASVs accounted for 31.95% of observations.

An ASV does not necessarily represent a unique
bacterial species.

## Group-Level Results

| Group | Final sequences | DADA2 retention |
|---|---:|---:|
| NC | 140,923 | 46.11% |
| CON | 181,860 | 51.78% |
| BU | 207,416 | 54.76% |

Treatment assignments follow the previously
documented sample-name-based metadata mapping.

The NC group showed lower final sequencing depth
and merging retention than the other groups.

Sequencing depth differences must be considered
during downstream statistical analysis.

## Output Files

Results/feature-table.qza
Results/rep-seqs.qza
Results/denoising-stats.qza
Results/base-transition-stats.qza

## Visualizations

Results/denoising-stats.qzv
Results/feature-table-summary.qzv
Results/rep-seqs.qzv

## Exported Results

Results/DADA2_Statistics/
Results/ASV_Frequencies/
Results/ASV_Sequences/

## Scientific Interpretation

All biological samples were retained.

The minimum sequencing depth was 14,197,
which permits further evaluation of diversity.

An appropriate rarefaction depth will be selected
later using alpha rarefaction analysis.

The relatively substantial chimera removal
and group-specific retention differences
should be considered during interpretation.

## Limitations

The current DADA2 parameters have not been
compared with alternative truncation settings.

Representative sequence lengths have not yet
been independently examined.

Base-transition statistics were generated,
but the error model has not yet been inspected.

Taxonomic composition remains unknown.

## Reproducibility

Scripts/08_dada2_denoising.sh

## Reference

Callahan BJ et al. (2016).
DADA2: High-resolution sample inference from
Illumina amplicon data.
Nature Methods, 13, 581-583.
https://doi.org/10.1038/nmeth.3869

## Next Stage

SILVA 144 reference database verification
and bacterial taxonomic classification.
