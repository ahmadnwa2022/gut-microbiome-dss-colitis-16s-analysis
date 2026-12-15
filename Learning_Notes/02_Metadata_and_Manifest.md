# Lesson 2: Metadata and Manifest Preparation

Date: December 15, 2026

## Learning Objectives

- Understand experimental metadata.
- Organize biological samples into treatment groups.
- Understand CSV and TSV file formats.
- Generate metadata automatically using Python.
- Connect sample identifiers with sequencing files.

## Experimental Design

BioProject: PRJNA911642

- NC: Healthy control, n = 8.
- CON: DSS-induced colitis, n = 8.
- BU: DSS + Bacteroides uniformis, n = 8.

Total: 24 biological samples.

Treatment assignments were inferred from archived
sample names and are consistent with the publication.
An explicit sample-level treatment key was not verified.

## Sample Metadata

Original file:
Metadata/SraRunTable.csv

Processed file:
Metadata/sample-metadata.tsv

Script:
Scripts/03_prepare_metadata.py

Metadata includes sample accession, sample name,
experimental group, treatment, BioSample identifier,
age, sex, mouse strain, organism, sample source,
and biological replicate.

The archived sample-source label was preserved.

## Metadata Validation

- Total samples: 24.
- Unique sample IDs: 24.
- Three balanced experimental groups.
- Eight samples per group.

## FASTQ Manifest

Script:
Scripts/04_prepare_manifest.py

Output:
Metadata/manifest.tsv

Manifest columns:

- sample-id
- forward-absolute-filepath
- reverse-absolute-filepath

The script verifies that every sample has both
forward and reverse sequencing files.

All 48 FASTQ files were successfully located.

Absolute paths are machine-specific.
The Python script can regenerate the manifest
on another computer.

## Key Scientific Lesson

Metadata describes the biological characteristics
of samples. A manifest specifies the locations
of their sequencing files.

Accurate metadata is essential for reproducible
diversity analysis and statistical comparisons.

## Commands Used

python Scripts/03_prepare_metadata.py
python Scripts/04_prepare_manifest.py

## Original Study

https://pmc.ncbi.nlm.nih.gov/articles/PMC10425470/
