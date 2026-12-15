# Lesson 3: QIIME 2 Import and Quality Visualization

Date: December 15, 2026

## Software Environment

QIIME 2 / Rachis 2026.10
Ubuntu WSL2

## Learning Objectives

- Import external FASTQ sequencing data.
- Understand QIIME 2 semantic types.
- Understand QZA artifacts and QZV visualizations.
- Interpret sequencing depth histograms.
- Understand positional Phred quality plots.

## Data Import

Input:
Metadata/manifest.tsv

Semantic type:
SampleData[PairedEndSequencesWithQuality]

Input format:
PairedEndFastqManifestPhred33V2

Output:
Results/demux-paired-end.qza

Import completed successfully.

## QIIME 2 File Formats

QZA: An artifact containing data, semantic type,
metadata and analytical provenance.

QZV: An interactive visualization.

## Sequencing Summary

Command:

qiime demux summarize \
  --i-data Results/demux-paired-end.qza \
  --o-visualization Results/demux-summary.qzv

Visualization opened successfully using:
https://view.qiime2.org/

## Actual Results

- Biological samples: 24
- Forward reads: 1,255,388
- Reverse reads: 1,255,388
- Total individual reads: 2,510,776
- Average read pairs per sample: 52,308
- Minimum read pairs: 40,236
- Maximum read pairs: 70,481

## Scientific Interpretation

Forward and reverse frequency histograms were
identical, consistent with correct read pairing.

Imported read counts matched the original
FASTQ sequencing statistics.

No sample exclusion was justified solely by
raw sequencing depth.

## Interactive Quality Plots

Positional quality plots display the distribution
of Phred scores at individual nucleotide positions.

Important considerations include:

- Median quality score.
- Variation in quality between reads.
- Quality deterioration toward the 3-prime end.
- Forward and reverse read lengths.
- Expected amplicon length.
- Required overlap for paired-end merging.

The interactive plots were opened successfully.
Specific quality-based truncation parameters
have not yet been selected.

## Reproducibility

Script:
Scripts/05_import_and_summarize.sh

Large QZA and QZV files remain on local storage.

## Next Stage

Detect and remove sequencing primers using Cutadapt.
Generate post-trimming quality visualizations.
Determine appropriate DADA2 parameters.

## Documentation

https://docs.qiime2.org/en/2026.10/
