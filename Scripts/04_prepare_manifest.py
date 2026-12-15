import csv
from pathlib import Path

data_dir = Path("Raw_Data/NCBI_FASTQ").resolve()
rows = []

with open("Metadata/sample-metadata.tsv") as f:
    reader = csv.DictReader(f, delimiter="\t")

    for row in reader:
        sample = row["sample-id"]

        forward = data_dir / f"{sample}_1.fastq.gz"
        reverse = data_dir / f"{sample}_2.fastq.gz"

        if not forward.is_file() or not reverse.is_file():
            raise FileNotFoundError(f"Missing files: {sample}")

        rows.append([sample, str(forward), str(reverse)])

assert len(rows) == 24
assert len({r[0] for r in rows}) == 24

with open("Metadata/manifest.tsv", "w", newline="") as f:
    writer = csv.writer(f, delimiter="\t", lineterminator="\n")

    writer.writerow([
        "sample-id",
        "forward-absolute-filepath",
        "reverse-absolute-filepath"
    ])

    writer.writerows(rows)

print("Manifest created successfully.")
print("Total samples:", len(rows))
print("Total FASTQ files:", len(rows) * 2)
