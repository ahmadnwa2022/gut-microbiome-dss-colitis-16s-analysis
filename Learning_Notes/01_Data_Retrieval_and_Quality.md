# Lesson 1: Sequencing Data Retrieval and Quality Assessment

## Learning objectives

- Understand BioProject, BioSample and SRA accession numbers.
- Retrieve public microbiome sequencing data.
- Understand paired-end FASTQ files.
- Verify downloaded data using MD5 checksums.
- Interpret Phred quality scores.
- Evaluate data suitability before DADA2 analysis.

## Dataset

BioProject: PRJNA911642
SRA Study: SRP413656
Samples: 24
Sequencing: Paired-end Illumina
Target: 16S rRNA V3-V4

## Data retrieval

Downloaded metadata from NCBI SRA Run Selector.
Retrieved FASTQ download links from ENA.
Downloaded 48 compressed FASTQ files.

## File integrity

All 48 FASTQ files passed MD5 verification.
MD5 checksums verify that downloaded files match
the files distributed by the sequencing archive.

## Understanding FASTQ files

Each sequencing read contains four lines:

1. Sequence identifier
2. Nucleotide sequence
3. Separator (+)
4. Encoded quality scores

Paired-end sequencing produces forward (R1)
and reverse (R2) reads.

## Quality assessment results

Total individual reads: 2,510,776
Constant Q30 reads: 2,199,331
Percentage of constant Q30 reads: 87.60%

The first forward FASTQ file contained only
Q30 and Q3 quality scores.

## Scientific interpretation

Phred scores represent estimated probabilities
of nucleotide base-calling errors.

Q30 represents an estimated error probability of 0.1%.
Q3 represents an estimated error probability of about 50%.

The unusual quality distribution suggests that
the archived quality scores may have been simplified.

The exact origin of this pattern remains unconfirmed.

## Why quality scores matter for DADA2

DADA2 uses quality scores and observed sequence
errors to estimate an error model and distinguish
biological sequence variants from sequencing errors.

Simplified quality scores may affect this process.

## Troubleshooting and alternative retrieval

Installed SRA Toolkit version: 3.4.1

Downloaded one test sample using:

prefetch SRR22803364 -O Raw_Data/NCBI_Test/SRR22803364

NCBI confirmed successful retrieval of the
SRA Normalized Format.

Next, extract FASTQ files and inspect their
quality scores before selecting the final dataset.

## References

https://www.ncbi.nlm.nih.gov/sra/docs/sra-data-formats/

https://www.ncbi.nlm.nih.gov/bioproject/PRJNA911642

https://pmc.ncbi.nlm.nih.gov/articles/PMC10425470/

## Key lesson

Successful data downloading does not guarantee
that sequencing data are suitable for every
bioinformatics analysis method.

Always evaluate data quality before processing.
