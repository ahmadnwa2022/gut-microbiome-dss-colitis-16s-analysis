import csv
from pathlib import Path

with open("Results/Taxonomy/taxonomy.tsv") as f:
    taxonomy = {
        r["Feature ID"]: r
        for r in csv.DictReader(f, delimiter="\t")
    }

with open("Results/ASV_Frequencies/metadata.tsv") as f:
    abundance = {
        r["Feature ID"]: r
        for r in csv.DictReader(f, delimiter="\t")
        if not r["Feature ID"].startswith("#")
    }

fasta = Path(
    "Results/ASV_Sequences/dna-sequences.fasta"
).read_text()

results = []

for record in fasta.split(">")[1:]:
    lines = record.splitlines()
    asv = lines[0].split()[0]
    sequence = "".join(lines[1:])
    length = len(sequence)

    tax = taxonomy[asv]
    freq = abundance[asv]

    count = int(float(freq["Frequency"].replace(",", "")))

    results.append([
        asv,
        length,
        count,
        freq["No. of Samples Observed In"],
        tax["Confidence"],
        tax["Taxon"]
    ])

assert len(results) == 1007

header = [
    "ASV_ID", "Length_bp", "Frequency",
    "Sample_Prevalence", "Confidence", "Taxonomy"
]

with open("Results/ASV_Quality_Control.tsv", "w") as f:
    writer = csv.writer(f, delimiter="\t")
    writer.writerow(header)
    writer.writerows(results)

short = [r for r in results if r[1] < 400]

with open("Results/Short_ASVs.tsv", "w") as f:
    writer = csv.writer(f, delimiter="\t")
    writer.writerow(header)
    writer.writerows(short)

print("Total ASVs:", len(results))
print("Short ASVs:", len(short))
print("Total sequence observations:", sum(r[2] for r in results))
print("Short ASV observations:", sum(r[2] for r in short))

for r in short:
    print("\nASV:", r[0])
    print("Length:", r[1], "bp")
    print("Abundance:", r[2])
    print("Samples detected:", r[3])
    print("Confidence:", r[4])
    print("Taxonomy:", r[5])

print("\nQuality control tables saved successfully.")
