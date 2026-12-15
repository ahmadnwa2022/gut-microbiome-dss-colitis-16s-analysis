# Lesson 4: Primer Detection, Removal and Quality Assessment

Date: December 15, 2026
BioProject: PRJNA911642

## Learning Objectives

- Identify sequencing primers computationally.
- Understand degenerate nucleotide symbols.
- Detect technical sequences preceding primers.
- Remove primers using Cutadapt.
- Evaluate sequencing read retention.
- Interpret positional Phred quality scores.
- Select evidence-based DADA2 parameters.

## Primer Sequences

Target region: 16S rRNA V3-V4

338F: ACTCCTACGGGAGGCAGCAG
806R: GGACTACHVGGGTWTCTAAT

Degenerate nucleotide symbols:
H = A, C or T
V = A, C or G
W = A or T

## Dataset-wide Primer Detection

Script: Scripts/06_check_primers.py
Results: Results/Primer_Detection.tsv

Forward primer detection: 87.47%
Reverse primer detection: 91.04%

Forward primer at offset 6: 87.20%
Reverse primer at offset 6: 90.66%

Most detected primers occurred after six additional
nucleotides. Their precise function was not established.

Exact matching may underestimate primer presence
because of sequencing errors or sequence variation.

## Cutadapt Strategy

Used anchored primers with six leading wildcards.

Error rate: 0.1
Insertions and deletions: Not permitted
Untrimmed pairs: Discarded
Pair filter: any
Threads: 4

Both reads were required to match their respective
primer patterns for the pair to be retained.

Expected removed length: 26 bp per read.

Script: Scripts/07_remove_primers.sh

## Verified Results

Raw read pairs: 1,255,388
Retained read pairs: 1,035,639
Removed read pairs: 219,749
Read retention: 82.50%

Samples retained: 24 of 24
Observed trimmed read length: 275 bp
Minimum retained pairs per sample: 32,691
Maximum retained pairs per sample: 59,343
Mean retained pairs per sample: 43,152

Individual sample retention: 77.34% to 99.10%.

## Retention by Treatment Group

NC: 81.26%
CON: 84.32%
BU: 81.86%

No major aggregate retention imbalance was apparent.
Taxon-specific trimming bias cannot be ruled out.

## Quality Assessment

The actual trimmed-summary.qzv file was inspected,
including positional quality statistics and provenance.

Forward median quality:
200 bp: Q38
250 bp: Q37
260 bp: Q37

Reverse median quality:
175 bp: Q36
200 bp: Q32
225 bp: Q25
250 bp: Q22
260 bp: Q16

Both directions showed very low terminal quality.

## Proposed DADA2 Parameters

Forward truncation: 260 bp
Reverse truncation: 200 bp
Trim-left: 0 for both directions
Maximum expected errors: 2 per direction
Minimum overlap: 12 bp
Chimera method: consensus
Threads: 4

For an estimated 425 bp primer-free amplicon:

Expected overlap = 260 + 200 - 425 = 35 bp.

Actual amplicon lengths vary among bacterial taxa.
Parameters must be evaluated using DADA2 statistics.

## Key Scientific Lessons

- Primer removal and quality truncation are different.
- Exact primer matching can underestimate primer presence.
- Reverse reads may deteriorate faster than forward reads.
- Excessive truncation can prevent paired-read merging.
- Retention must be monitored across biological groups.
- Denoising parameters should be based on actual data.

## Limitations

Residual primer presence was not independently tested.
The cutadapt-stats.qza artifact was not separately inspected.
Read counts and trimming parameters were verified using
trimmed-summary.qzv and its embedded provenance.

## References

Original study:
https://pmc.ncbi.nlm.nih.gov/articles/PMC10425470/

Cutadapt:
https://cutadapt.readthedocs.io/

QIIME 2 DADA2:
https://docs.qiime2.org/en/2026.10/references/plugins/dada2/
