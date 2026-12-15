# Lesson 1B: NCBI Data Retrieval, FASTQ Conversion and Quality Control

## Date
December 15, 2026

## Research Project
BioProject: PRJNA911642
SRA Study: SRP413656

## Learning Objectives

- Understand differences between archived sequencing formats.
- Recognize simplified sequencing quality scores.
- Retrieve normalized SRA sequencing data.
- Convert SRA files into paired-end FASTQ files.
- Verify sequencing depth, file integrity and read pairing.
- Document scientific decisions for reproducibility.

## 1. Initial ENA Data Retrieval

Downloaded 48 compressed FASTQ files representing
24 biological samples.

All files passed MD5 checksum verification.

Total reads: 2,510,776
Compressed data size: approximately 86 MB.

## 2. Identification of a Quality Score Problem

Initial quality assessment identified:

- Constant Q30 reads: 2,199,331
- Percentage of constant Q30 reads: 87.60%

The examined forward FASTQ file contained only
Q30 and Q3 quality characters.

This suggested simplified sequencing quality information.

## 3. Understanding Phred Quality Scores

Phred scores estimate the probability of base-calling errors.

Q = -10 log10(P)

Where P is the estimated probability of an incorrect base call.

Examples:

- Q10: 10% error probability
- Q20: 1% error probability
- Q30: 0.1% error probability
- Q40: 0.01% error probability

FASTQ files encode these scores as characters.

Under Phred+33 encoding:

- G represents Q38.
- F represents Q37.
- C represents Q34.
- ? represents Q30.
- $ represents Q3.
- # represents Q2.

## 4. Why Quality Scores Matter for DADA2

DADA2 uses sequencing quality information and observed
sequence errors to estimate an error model.

Simplified quality scores may compromise error modeling
and the identification of genuine biological variants.

Therefore, we investigated an alternative data source
before proceeding with denoising.

## 5. NCBI SRA Toolkit

Software version: 3.4.1

Downloaded a test sample in SRA Normalized Format.

Command:

prefetch SRR22803364 -O Raw_Data/NCBI_Test/SRR22803364

The downloaded data were successfully validated.

## 6. Troubleshooting File Paths

The initial fasterq-dump command failed because
the expected file path was incorrect.

The actual location contained an additional
SRR22803364 directory.

The find command identified the correct location.

The corrected conversion produced:

- Sequencing spots: 53,892
- Individual reads: 107,784
- Reads written: 107,784

Lesson: Verify actual file locations before running
downstream bioinformatics commands.

## 7. Comparison of ENA and NCBI Data

The examined DNA sequence was identical between
ENA and NCBI FASTQ records.

However, NCBI provided variable per-base quality scores.

The tested NCBI forward file contained quality scores
ranging from Q2 to Q38.

Approximately 69.9% of its bases had Q38.

The NCBI normalized dataset was therefore selected
for subsequent analysis.

Quality profiles across all samples will be examined
before choosing DADA2 filtering and truncation parameters.

## 8. Downloading All Normalized SRA Files

Command:

prefetch --option-file Metadata/SRR_Acc_List.txt -O Raw_Data/NCBI_Full

All 24 normalized SRA files downloaded successfully.

No unresolved dependencies were reported.

## 9. Batch FASTQ Conversion

Created a reusable Bash script:

Scripts/02_convert_ncbi_sra.sh

The script uses fasterq-dump to separate paired-end
sequencing reads and gzip to compress the output.

Four processing threads were used.

All 24 SRA conversions completed successfully.

## 10. Final Dataset Statistics

| Parameter | Result |
|---|---:|
| Biological samples | 24 |
| Forward FASTQ files | 24 |
| Reverse FASTQ files | 24 |
| Total individual reads | 2,510,776 |
| Total read pairs | 1,255,388 |
| Mean read pairs per sample | 52,308 |
| Minimum read pairs per sample | 40,236 |
| Maximum read pairs per sample | 70,481 |
| Compressed data size | 334 MB |

Individual sequencing depth results:

Results/Raw_Read_Counts.tsv

Columns: SRA accession, forward read count, reverse read count.

## 11. File Integrity Verification

All compressed FASTQ files passed gzip integrity testing.

Forward and reverse read counts matched for every sample.

Read identifiers were compared between forward and
reverse FASTQ files using cmp.

All 24 samples passed the read identifier comparison.

This supports correct pairing and ordering of reads.

## 12. Scientific Interpretation

All samples contained more than 40,000 raw read pairs.

No sample exclusion was justified solely by raw
sequencing depth.

Final usable sequencing depth must be evaluated after
primer removal, quality filtering, denoising,
paired-read merging and chimera removal.

## 13. Data Management

Original ENA FASTQ files were preserved.

Original NCBI SRA files were preserved.

Converted NCBI FASTQ files are stored in:

Raw_Data/NCBI_FASTQ/

Large sequencing files are excluded from GitHub.

Scripts, metadata, results and educational notes
are maintained under version control.

## 14. Key Lessons

- File integrity does not guarantee biological data quality.
- Sequencing repositories may distribute different quality information.
- Investigate unexpected results before continuing.
- Verify paired-read counts and identifiers.
- Preserve original data.
- Document every analytical decision.
- Use reusable scripts for reproducibility.

## References

NCBI SRA:
https://www.ncbi.nlm.nih.gov/sra

BioProject:
https://www.ncbi.nlm.nih.gov/bioproject/PRJNA911642

Original study:
https://pmc.ncbi.nlm.nih.gov/articles/PMC10425470/

DADA2:
https://benjjneb.github.io/dada2/

## Next Stage

Prepare sample metadata and a paired-end FASTQ manifest.

Import sequencing data into QIIME 2.

Visualize sequencing quality and determine appropriate
primer removal and DADA2 processing parameters.
