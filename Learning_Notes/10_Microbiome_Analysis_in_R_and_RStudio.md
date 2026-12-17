# Lesson 10 - Microbiome Analysis in R and RStudio

## Dataset
- BioProject: PRJNA911642
- Mouse DSS colitis and Bacteroides uniformis intervention.
- 24 biological samples, three groups of eight.
- 1007 ASVs and 530199 post-denoising reads.
- Diversity rarefaction depth: 13210 reads.

## Software and packages
- R and RStudio on Windows.
- Phyloseq, vegan, ggplot2, tidyverse, pheatmap and ape.
- QIIME 2 exports generated using Ubuntu WSL2.
- Package versions documented in R_Session_Info.txt.

## Skills practiced
- Importing ASV counts, taxonomy and sample metadata.
- Constructing and validating phyloseq objects.
- Importing phylogenetic trees.
- Sequencing depth visualization.
- Alpha diversity and pairwise Kruskal-Wallis tests.
- Benjamini-Hochberg FDR correction.
- Bray-Curtis, Jaccard and UniFrac distance analysis.
- Principal coordinates analysis (PCoA).
- PERMANOVA and PERMDISP using vegan.
- Phylum- and genus-level relative abundance analysis.
- Log-transformed and row-standardized heatmaps.
- ANCOM-BC2 volcano and effect-size forest plots.
- R Markdown and reproducible analytical workflows.
- High-resolution PNG and vector PDF figure exports.

## Main findings
- Overall PERMANOVA was significant for all four metrics.
- No significant PERMDISP results were detected.
- Robust genus-level findings: CON vs NC = 7.
- Robust genus-level findings: BU vs CON = 0.
- Robust genus-level findings: BU vs NC = 2.

## Interpretation and limitations
- Community-level differences do not imply full restoration.
- Relative abundance plots are descriptive.
- Heatmap colors represent within-taxon standardized values.
- Unresolved taxonomy cannot establish species identity.
- Forest plot intervals are approximate unadjusted Wald intervals.
- Animal cage-level independence was not independently verified.

## Outputs
- Nine analytical figures in PNG and PDF formats.
- Statistical and relative abundance tables.
- R session information.
- R Markdown and reproducible R script.

## Technical troubleshooting
- Resolved Windows ape package loading issues.
- Restarted R sessions after package installation.
- Configured inline R Markdown chunk output.
- Resolved chunk syntax and figure legend clipping.
