#!/bin/bash
set -euo pipefail

mkdir -p Raw_Data

awk -F '\t' 'NR>1 {
    n=split($2,a,";");
    for(i=1;i<=n;i++)
        if(a[i]!="") print "https://" a[i]
}' Metadata/ENA_RunReport.tsv > Metadata/FASTQ_URLs.txt

wget -c -P Raw_Data -i Metadata/FASTQ_URLs.txt

echo "FASTQ download completed."
