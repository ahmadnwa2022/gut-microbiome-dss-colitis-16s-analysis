# Lesson 9: Differential Abundance Analysis

Date: December 16, 2026
BioProject: PRJNA911642

## Learning Objectives

- Understand microbiome compositionality.
- Understand differential abundance analysis.
- Aggregate ASVs at the genus level.
- Perform ANCOM-BC2 analysis.
- Interpret reference-group coefficients.
- Understand log fold changes and standard errors.
- Apply multiple-testing correction.
- Evaluate pseudocount sensitivity.
- Integrate statistical results using Python.
- Match ASVs with taxonomic assignments.

## Input Data

Original unrarefied feature table:
Results/feature-table.qza

Samples: 24
Experimental groups: NC, CON, BU
Samples per group: 8
Original ASVs: 1,007
Sequence observations: 530,199

The unrarefied count table was used for differential
abundance rather than the rarefied diversity table.

## Taxonomic Aggregation

Database: SILVA 144
Genus-level aggregation: Level 7

Unresolved taxonomic assignments were retained.
These features should not be interpreted as
individually identified bacterial genera.

## Statistical Method

ANCOM-BC2 was applied at genus and ASV levels.

Parameters:

- Fixed-effects formula: group
- Reference groups: CON and NC
- Prevalence cutoff: 0.10
- Significance threshold: 0.05
- P-value adjustment: Benjamini-Hochberg
- Pseudocount sensitivity analysis: enabled
- Number of processes: 1
- Structural-zero classification: not enabled

Four models were generated to obtain three
distinct biological comparisons at each resolution.

## Statistical Outputs

lfc: Log fold change
se: Standard error
W: Test statistic
p: Unadjusted p-value
q: Adjusted p-value
diff: Differential abundance indicator
passed_ss: Sensitivity test indicator
diff_robust: Robust differential abundance indicator

Positive log fold changes indicate higher estimated
abundance relative to the specified reference.

Negative log fold changes indicate lower abundance.

## Genus-Level Results

Taxonomic features represented: 129
Features with estimated coefficients: 116

| Contrast | Significant | Robust | FDR verified |
|---|---:|---:|---:|
| CON vs NC | 11 | 7 | 7 |
| BU vs CON | 4 | 0 | 0 |
| BU vs NC | 6 | 2 | 2 |

## ASV-Level Results

Original ASVs: 1,007
ASVs represented in model output: 442
ASVs with estimated coefficients: 344

| Contrast | Significant | Robust | FDR verified |
|---|---:|---:|---:|
| CON vs NC | 20 | 10 | 8 |
| BU vs CON | 8 | 0 | 0 |
| BU vs NC | 4 | 3 | 3 |

Missing coefficients were not interpreted as
evidence of unchanged abundance.

## Python-Based Data Integration

Python libraries:

- pathlib
- json
- pandas
- statsmodels

Eight JSONL outputs from each model were combined
using full feature identifiers.

ASV identifiers were matched with SILVA taxonomy
and classification confidence scores.

Disease contrast coefficient signs were reversed
to consistently represent CON versus NC.

Additional Benjamini-Hochberg correction was
performed across three distinct contrasts,
separately for genus and ASV levels.

Original adjusted p-values and sensitivity
indicators were preserved.

## Scientific Interpretation

DSS colitis was associated with robust differential
abundance at both genus and ASV levels.

Bacteroides uniformis treatment was associated with
significant community-level differences based on
the previous PERMANOVA analysis.

However, no individual genus-level feature or ASV
passed robust differential abundance criteria
when comparing BU against CON.

Treatment-associated candidates that failed
sensitivity testing remain exploratory.

Treated mice retained measurable differences
from healthy controls.

## Limitations

- Eight biological samples per experimental group.
- Potential cage effects remain unevaluated.
- Limited statistical power for individual taxa.
- Treatment assignments inferred from sample names.
- Unresolved genus-level taxonomic assignments.
- Potential sensitivity to prevalence filtering.
- Differential abundance does not directly measure
  experimentally validated absolute bacterial abundance.
- Genus and ASV assignments do not establish
  strain identity or functional activity.
- Non-significant results do not establish equivalence.
- Repeated reference-group models may produce
  slightly different statistical estimates.

## Reproducibility

Scripts/14_combine_ancombc2_results.py
Scripts/15_differential_abundance.sh

Original statistical outputs and combined TSV
tables are preserved in:

Results/Differential_Abundance/

## Next Stage

RStudio, phyloseq, vegan, ggplot2 and
publication-quality scientific visualizations.
