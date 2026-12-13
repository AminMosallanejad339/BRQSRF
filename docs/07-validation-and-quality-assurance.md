# 7. Validation and quality assurance

## 7.1 QC is question- and modality-dependent

Define QC metrics and thresholds in relation to the data-generating process, platform, organism, assay, biological question, and downstream method. Do not copy thresholds from a different assay or protocol without justification.

## 7.2 QC layers

1. **Input integrity:** file readability, checksums, format, completeness.
2. **Sample/assay QC:** assay-specific quality indicators and contamination checks.
3. **Processing QC:** transformation success, mapping/quantification metrics, reference compatibility.
4. **Dataset-level QC:** sample relationships, outliers, batch effects, missingness, replicate concordance.
5. **Statistical QC:** assumptions, diagnostics, influential observations, model fit, multiplicity.
6. **Biological validation:** plausibility, independent datasets, orthogonal assays, external evidence.
7. **Reporting QC:** consistency between text, tables, figures, metadata, and deposited outputs.

## 7.3 Validation types

Distinguish:
- technical verification (pipeline step behaves as intended);
- internal validation (within the development dataset);
- cross-validation (resampling under a specified scheme);
- external validation (independent data relevant to target use);
- orthogonal/experimental validation (different measurement principle);
- biological replication (independent biological evidence).

These are not interchangeable. The appropriate form depends on the claim being made.

## 7.4 Sensitivity and robustness

Where decisions may materially affect results, compare plausible alternatives, such as filtering thresholds, normalization, reference versions, model specifications, batch handling, or feature selection. Record the alternatives and their consequences. Do not perform sensitivity analysis merely as a ritual; link it to a plausible source of uncertainty.

## 7.5 Evidence trail

Every critical QC or validation conclusion should point to a report, table, log, plot, or independent source. Record exceptions and unresolved failures.
