# Microbiome Analysis Log

## December 14, 2026

### Completed

- Configured Ubuntu and WSL 2.
- Installed QIIME 2 / Rachis 2026.10.1.
- Configured SILVA 144 classifier.
- Created a separate R environment.
- Identified public dataset PRJNA911642.
- Downloaded SRA metadata and accession list.
- Created local research directories.
- Initialized Git repository.
- Configured GitHub remote and researcher identity.

### Next Steps

- Verify sample metadata.
- Download raw FASTQ sequencing files.
- Import sequencing data into QIIME 2.
- Assess sequencing quality.


## December 15, 2026

### Completed

- Investigated simplified ENA sequencing quality scores.
- Retrieved 24 normalized NCBI SRA files.
- Converted all SRA files into 48 paired-end FASTQ files.
- Verified gzip file integrity.
- Confirmed 2,510,776 individual sequencing reads.
- Calculated sequencing depth for all 24 samples.
- Confirmed matching forward and reverse read counts.
- Verified paired-read identifiers for all 24 samples.
- Selected normalized NCBI data for downstream analysis.
- Prepared detailed educational notes.

### Scientific Decision

Use NCBI normalized sequencing data because the tested
sample retains detailed per-base quality information
required for more informative DADA2 error modeling.

### Next Steps

- Prepare experimental sample metadata.
- Create paired-end FASTQ manifest.
- Import sequencing data into QIIME 2.
- Examine quality profiles across all samples.
- Remove sequencing primers.
- Perform DADA2 denoising.

## December 15, 2026 - Metadata and QIIME 2 Import

- Generated sample metadata for 24 samples.
- Assigned three experimental groups, eight samples each.
- Generated paired-end FASTQ manifest.
- Successfully imported all sequencing data into QIIME 2.
- Generated and opened demux-summary.qzv.
- Confirmed 1,255,388 forward and reverse reads.
- Documented Lessons 2 and 3.
- Created reusable import and visualization script.

Next: Primer detection, Cutadapt trimming,
post-trimming quality assessment and DADA2 denoising.

## December 15, 2026 - Metadata and QIIME 2 Import

- Generated sample metadata for 24 samples.
- Assigned three experimental groups, eight samples each.
- Generated paired-end FASTQ manifest.
- Successfully imported all sequencing data into QIIME 2.
- Generated and opened demux-summary.qzv.
- Confirmed 1,255,388 forward and reverse reads.
- Documented Lessons 2 and 3.
- Created reusable import and visualization script.

Next: Primer detection, Cutadapt trimming,
post-trimming quality assessment and DADA2 denoising.

## December 15, 2026 - Primer Removal

- Quantified primer presence across all 48 FASTQ files.
- Identified six preceding technical nucleotides.
- Completed Cutadapt primer trimming.
- Retained 1,035,639 read pairs (82.50%).
- Retained all 24 biological samples.
- Reviewed actual post-trimming quality statistics.
- Selected initial DADA2 truncation lengths of 260/200 bp.
- Documented Lesson 4 and reusable scripts.

Next: DADA2 denoising and ASV generation.

## December 15, 2026 - DADA2 Denoising

- Successfully completed paired-end DADA2 denoising.
- Execution time: 37 minutes and 8 seconds.
- Generated 1,007 unique ASVs.
- Retained 530,199 non-chimeric sequences.
- Retained all 24 biological samples.
- Final depth: 14,197 to 36,892 sequences per sample.
- Overall raw read retention: 42.23%.
- Examined sample-level and group-level read retention.
- Documented DADA2 parameters and scientific reasoning.
- Exported sequencing statistics and ASV results.
- Created Lesson 5 learning notes and reusable script.

Next: SILVA database verification and taxonomy.

## December 15, 2026 - Taxonomic Classification

- Successfully classified 1,007 ASVs using SILVA 144.
- All ASVs were assigned to Bacteria.
- Mean classification confidence: 95.63%.
- Phylum assignments: 1,004 ASVs.
- Genus assignments: 718 ASVs.
- Verified database-specific taxonomy hierarchy.
- Generated interactive microbial composition plots.
- Examined descriptive treatment-group differences.
- Exported taxonomy and abundance tables.
- Documented Lesson 6.

Next: Short ASV quality control and phylogenetic analysis.

## December 15, 2026 - Phylogenetic Analysis

- Completed final quality assessment of 1,007 ASVs.
- Investigated seven unusually short ASVs.
- Short ASVs accounted for only 14 sequence observations.
- Retained all ASVs for primary analysis.
- Completed MAFFT multiple sequence alignment.
- Completed alignment masking.
- Constructed phylogenetic tree using FastTree.
- Generated midpoint-rooted phylogenetic tree.
- Exported the tree in Newick format.
- Verified all 1,007 ASV identifiers in the tree.
- No missing, unexpected or duplicate identifiers.
- Documented Lesson 7 and reusable scripts.

Next: Alpha rarefaction and microbial diversity analysis.

## December 16, 2026 - Microbial Diversity

- Completed alpha rarefaction analysis.
- Selected sampling depth of 13,210 sequences.
- Retained all 24 biological samples.
- Generated four alpha diversity metrics.
- Generated four beta diversity distance matrices.
- Completed Kruskal-Wallis statistical comparisons.
- Evaluated multiple-testing correction.
- Completed PERMANOVA and PERMDISP analyses.
- Calculated PERMANOVA effect sizes.
- Examined actual PCoA coordinates.
- Observed significant treatment-related community differences.
- Documented numerical but non-significant alpha diversity recovery.
- Exported numerical diversity results.
- Created Lesson 8 learning notes and reusable script.

Next: Differential abundance analysis and RStudio.

## December 16, 2026 - Differential Abundance

- Generated genus-level abundance table using SILVA 144.
- Completed four ANCOM-BC2 models.
- Evaluated three biological contrasts at two taxonomic resolutions.
- Examined pseudocount sensitivity.
- Integrated statistical outputs using Python and Pandas.
- Applied additional FDR correction using Statsmodels.
- Generated combined differential abundance tables.
- Verified statistical summary counts.
- Documented scientific findings and limitations.
- Created Lesson 9 learning notes and reusable scripts.

Next: RStudio microbiome analysis.

## Lesson 10: R-based microbiome analysis

- Validated phyloseq object with 1007 ASVs and 24 samples.
- Generated sequencing depth and alpha diversity plots.
- Reproduced beta diversity and permutation tests in R.
- Generated taxonomic composition and abundance heatmaps.
- Visualized ANCOM-BC2 differential abundance results.
- Exported figures, statistical tables and session information.
- Prepared reproducibility documentation.
