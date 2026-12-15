import csv
from collections import Counter

groups = Counter()
rows = []

with open("Metadata/SraRunTable.csv", newline="") as f:
    reader = csv.DictReader(f)

    for row in reader:
        name = row["Sample Name"]
        prefix = name.upper().split("_")[0]

        if prefix == "NC":
            group = "NC"
            treatment = "Healthy_control"
        elif prefix == "CON":
            group = "CON"
            treatment = "DSS_colitis"
        elif prefix == "B":
            group = "BU"
            treatment = "DSS_B_uniformis"
        else:
            raise ValueError(f"Unknown sample: {name}")

        groups[group] += 1

        rows.append([
            row["Run"],
            name,
            group,
            treatment,
            row["BioSample"],
            row["AGE"],
            row["sex"],
            row["breed"],
            row["Organism"],
            row["tissue"],
            row["replicate"]
        ])

assert len(rows) == 24
assert len({r[0] for r in rows}) == 24
assert groups == {"NC": 8, "CON": 8, "BU": 8}

with open("Metadata/sample-metadata.tsv", "w", newline="") as f:
    writer = csv.writer(f, delimiter="\t", lineterminator="\n")

    writer.writerow([
        "sample-id",
        "sample-name",
        "group",
        "treatment",
        "biosample",
        "age",
        "sex",
        "strain",
        "organism",
        "sample-source",
        "replicate"
    ])

    writer.writerows(rows)

print("Metadata created successfully.")
print("Total samples:", len(rows))

for group, count in sorted(groups.items()):
    print(group, count)
