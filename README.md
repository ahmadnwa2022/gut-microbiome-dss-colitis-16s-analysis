# Gut Microbiome Analysis in DSS-Induced Colitis

## Project Overview

A reproducible bioinformatics practice project investigating
gut microbiome alterations in DSS-induced colitis and
Bacteroides uniformis intervention using publicly available
16S rRNA sequencing data.

## Researcher

Ahmad Ud Din, Ph.D.

## Dataset

- BioProject: PRJNA911642
- SRA Study: SRP413656
- Organism: Mus musculus
- Mouse strain: C57BL/6
- Samples: 24
- Sequencing: Illumina paired-end
- Target region: 16S rRNA V3-V4
- Sample type: Feces

## Experimental Groups

- NC: Healthy control
- CON: DSS-induced colitis
- B: Bacteroides uniformis intervention

Eight samples per group. Group assignments will be
verified against the original study metadata.

## Software and Tools

- Ubuntu / WSL 2
- QIIME 2 / Rachis 2026.10.1
- DADA2
- SILVA 144
- Python
- R
- phyloseq
- vegan
- ggplot2
- Git and GitHub

## Analysis Workflow

1. Public sequencing data retrieval
2. Sample metadata preparation
3. FASTQ import
4. Sequence quality assessment
5. Primer and adapter removal
6. DADA2 denoising
7. ASV generation
8. Taxonomic classification
9. Phylogenetic analysis
10. Alpha diversity
11. Beta diversity
12. Differential abundance analysis
13. Statistical analysis and visualization

## Original Study

https://pmc.ncbi.nlm.nih.gov/articles/PMC10425470/

## Public Dataset

https://www.ncbi.nlm.nih.gov/bioproject/PRJNA911642

## Project Status

In progress - December 2026.

This project is an independent educational reanalysis
of publicly available sequencing data.

Raw sequencing data and large reference databases
are not stored in this repository.

## Lesson 10: RStudio microbiome analysis

R-based visualization and statistical analysis of
QIIME 2 and ANCOM-BC2 microbiome results.

- Nine analytical figures in Figures/.
- Statistical outputs in Results/R_Analysis/.
- Reproducible code in Scripts/.
- Detailed documentation in Learning_Notes/.
