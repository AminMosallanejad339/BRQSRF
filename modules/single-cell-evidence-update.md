# Evidence update: Single-cell analysis

> **Development status:** This is a supplementary methodological note.
> It does not define a universal single-cell workflow or replace
> assay-specific platform documentation.

## 1. Methodological references

Heumos L, Schaar AC, Lance C, et al.
*Best practices for single-cell analysis across modalities.*
Nature Reviews Genetics. 2023;24:550–572.
https://doi.org/10.1038/s41576-023-00586-w

This review provides methodological guidance across single-cell
analysis modalities. It should be treated as a review and
best-practice resource, not a formal universal standard.

The existing Luecken and Theis (2019) tutorial remains a foundational
reference for scRNA-seq analysis:

https://doi.org/10.15252/msb.20188746

Neither reference prescribes one pipeline for all tissues,
platforms, or research questions.

## 2. Study design and biological replication

Record:

- donor or individual identifiers;
- specimen identifiers;
- biological conditions;
- collection time points;
- experimental batches;
- sample multiplexing and pooling;
- number of cells captured per sample;
- number of cells retained after quality control.

The biological unit must be defined before statistical analysis.

Cells from the same donor or specimen are not automatically
independent biological replicates.

For condition comparisons, consider pseudobulk, mixed-effects,
or other methods that appropriately account for study structure
and the target estimand.

## 3. Quality control and preprocessing

Document the platform and chemistry, raw data processing, cell
calling, barcode and UMI handling, reference genome, annotation
release, ambient RNA handling, and doublet assessment.

Where applicable, report:

- detected genes or features;
- UMI counts;
- mitochondrial and ribosomal fractions;
- doublet scores;
- ambient RNA indicators;
- sample-level quality metrics;
- numbers of cells removed at each filtering stage.

Filtering criteria should be justified for the tissue, cell type,
platform, and experimental context.

Do not adopt one set of numerical filtering thresholds as a
universal BRQSRF requirement.

## 4. Integration and batch correction

Describe:

- whether integration was performed;
- biological and technical sources of variation;
- integration method and version;
- features used;
- parameters and reference strategy;
- how overcorrection was assessed;
- whether biological differences were preserved.

Integration should not be assumed to improve an analysis merely
because it reduces visible batch separation.

## 5. Cell annotation and downstream analysis

Report the evidence used for cell-type annotation, including
marker selection, reference datasets, automated annotation tools,
and manual review.

Distinguish descriptive cell-level analyses from donor-level
statistical inference.

For differential expression or abundance comparisons, document
the statistical unit, model, covariates, multiple-testing procedure,
and assumptions.

## 6. Reproducibility

Preserve exact software versions, reference files, parameters,
random seeds where applicable, and intermediate outputs needed
to trace the analysis.

Report cell and donor counts at each major stage.

## 7. Source-selection caution

A newer publication is not automatically a more reliable source.
Before adding a recent review or benchmark to the core bibliography,
check for corrections, expressions of concern, retractions, and
updates from the publisher.
