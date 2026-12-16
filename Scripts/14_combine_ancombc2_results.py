from pathlib import Path
import json
import pandas as pd
from statsmodels.stats.multitest import multipletests

base = Path("Results/Differential_Abundance")
output = base / "Combined_Results"
output.mkdir(exist_ok=True)

taxonomy = pd.read_csv(
    "Results/Taxonomy/taxonomy.tsv",
    sep="\t"
).set_index("Feature ID")

metrics = [
    "lfc", "se", "W", "p", "q",
    "diff", "passed_ss", "diff_robust"
]

def read_jsonl(path):
    with open(path) as f:
        next(f)
        records = [json.loads(line) for line in f if line.strip()]
    return pd.DataFrame(records).set_index("taxon")

models = {
    "Genus": [
        ("Genus_ANCOMBC2", "group::NC", "CON_vs_NC", -1),
        ("Genus_ANCOMBC2", "group::BU", "BU_vs_CON", 1),
        ("Genus_ANCOMBC2_NC", "group::BU", "BU_vs_NC", 1)
    ],
    "ASV": [
        ("ASV_ANCOMBC2_CON", "group::NC", "CON_vs_NC", -1),
        ("ASV_ANCOMBC2_CON", "group::BU", "BU_vs_CON", 1),
        ("ASV_ANCOMBC2_NC", "group::BU", "BU_vs_NC", 1)
    ]
}

for level, comparisons in models.items():

    tables = []

    for folder, column, contrast, sign in comparisons:

        data = pd.DataFrame({
            metric: read_jsonl(
                base / folder / f"{metric}.jsonl"
            )[column]
            for metric in metrics
        })

        data["lfc"] *= sign
        data["W"] *= sign
        data["contrast"] = contrast
        data["source_model"] = folder
        data["feature_id"] = data.index

        if level == "ASV":
            data["taxonomy"] = data.index.map(taxonomy["Taxon"])
            data["taxonomy_confidence"] = data.index.map(
                taxonomy["Confidence"]
            )
        else:
            data["taxonomy"] = data.index

        tables.append(data.reset_index(drop=True))

    combined = pd.concat(tables, ignore_index=True)

    valid = combined["p"].notna()

    combined.loc[valid, "q_across_contrasts"] = multipletests(
        combined.loc[valid, "p"],
        method="fdr_bh"
    )[1]

    combined["robust_across_contrasts"] = (
        combined["diff_robust"].eq(True)
        & combined["q_across_contrasts"].lt(0.05)
    )

    combined.to_csv(
        output / f"{level}_All_Results.tsv",
        sep="\t", index=False
    )

    combined[combined["diff"].eq(True)].to_csv(
        output / f"{level}_Significant_Results.tsv",
        sep="\t", index=False
    )

    combined[combined["diff_robust"].eq(True)].to_csv(
        output / f"{level}_Robust_Results.tsv",
        sep="\t", index=False
    )

    combined[combined["robust_across_contrasts"]].to_csv(
        output / f"{level}_FDR_Verified_Results.tsv",
        sep="\t", index=False
    )

    summary = combined.groupby("contrast").agg(
        features=("feature_id", "size"),
        estimated=("lfc", "count"),
        significant=("diff", "sum"),
        robust=("diff_robust", "sum"),
        FDR_verified=("robust_across_contrasts", "sum")
    )

    summary.to_csv(
        output / f"{level}_Statistical_Summary.tsv",
        sep="\t"
    )

    print(f"\n{level} LEVEL RESULTS")
    print(summary.to_string())

print("\nAnalysis completed successfully.")
