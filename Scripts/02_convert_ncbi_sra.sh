#!/bin/bash
set -euo pipefail

mkdir -p Raw_Data/NCBI_FASTQ

while IFS= read -r accession || [[ -n "$accession" ]]; do
    accession=${accession%$'\r'}
    [[ -z "$accession" ]] && continue

    echo "Processing $accession"

    fasterq-dump "Raw_Data/NCBI_Full/$accession/$accession.sra" \
        --split-files \
        -e 4 \
        -O Raw_Data/NCBI_FASTQ

    gzip "Raw_Data/NCBI_FASTQ/${accession}_1.fastq"
    gzip "Raw_Data/NCBI_FASTQ/${accession}_2.fastq"

done < Metadata/SRR_Acc_List.txt

echo "All SRA conversions completed."
