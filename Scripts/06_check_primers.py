import gzip
import re
import csv
from pathlib import Path

primers = {
    "1": re.compile(r"ACTCCTACGGGAGGCAGCAG"),
    "2": re.compile(r"GGACTAC[ACT][ACG]GGGT[AT]TCTAAT")
}

results = []

for file in sorted(Path("Raw_Data/NCBI_FASTQ").glob("*.fastq.gz")):

    sample, direction = file.name.replace(".fastq.gz", "").rsplit("_", 1)

    total = 0
    detected = 0
    offset6 = 0

    with gzip.open(file, "rt") as f:
        for header in f:
            sequence = f.readline().strip()
            f.readline()
            f.readline()

            total += 1
            match = primers[direction].search(sequence[:50])

            if match:
                detected += 1

                if match.start() == 6:
                    offset6 += 1

    percentage = 100 * detected / total

    results.append([
        sample, direction, total,
        detected, offset6, round(percentage, 2)
    ])

    print(f"{sample} R{direction}: {percentage:.2f}% primers detected")

with open("Results/Primer_Detection.tsv", "w", newline="") as f:
    writer = csv.writer(f, delimiter="\t")

    writer.writerow([
        "sample-id",
        "direction",
        "total-reads",
        "primers-detected",
        "primers-at-offset-6",
        "percentage-detected"
    ])

    writer.writerows(results)

print("\n=== FINAL SUMMARY ===")

for direction in ["1", "2"]:
    subset = [r for r in results if r[1] == direction]
    total = sum(r[2] for r in subset)
    detected = sum(r[3] for r in subset)
    offset6 = sum(r[4] for r in subset)

    print(f"R{direction} total reads: {total:,}")
    print(f"R{direction} primer detection: {100*detected/total:.2f}%")
    print(f"R{direction} primers at offset 6: {100*offset6/total:.2f}%")

print("\nResults saved to Results/Primer_Detection.tsv")
