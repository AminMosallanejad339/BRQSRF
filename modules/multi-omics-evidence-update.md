# Evidence update: Multi-omics integration

> **Development status:** This supplementary note expands the existing
> multi-omics module. It is not a validated integration pipeline
> or a universal benchmark.

## 1. Methodological reference

Baião AR, Cai Z, Poulos RC, Robinson PJ, Reddel RR, Zhong Q, Vinga S,
Gonçalves E.
*A technical review of multi-omics data integration methods: from
classical statistical to deep generative approaches.*
Briefings in Bioinformatics. 2025;26(4):bbaf355.
https://doi.org/10.1093/bib/bbaf355

This review discusses statistical and machine-learning approaches
to multi-omics integration, including deep generative methods.

It is a methodological review, not a formal standard or a universal
recommendation to use deep learning.

## 2. Integration question and design

Before selecting an integration method, define:

- the biological question;
- the role of each omics layer;
- the biological unit;
- the sample overlap between layers;
- the temporal relationship between measurements;
- expected sources of technical variation;
- the target estimand or prediction task.

Integration cannot compensate for inappropriate study design,
unmatched biological units, or unrecognized batch effects.

## 3. Data compatibility

For every layer, record:

- sample and subject identifiers;
- assay and platform;
- feature definitions;
- reference databases and releases;
- preprocessing and normalization;
- missingness;
- measurement scale;
- quality-control results.

Preserve a mapping table that links samples and subjects across
layers.

Do not assume that identically named sample identifiers refer
to the same biological unit without checking their provenance.

## 4. Missingness and batch effects

Describe missing data separately for each omics layer.

Distinguish:

- a layer not measured for a sample;
- a failed assay;
- a feature not detected;
- a value removed during quality control;
- a value missing during data integration.

State the assumptions and method used to handle missingness.

Assess batch effects within each layer before interpreting
cross-layer associations.

## 5. Integration strategy

Specify whether integration is:

- early or feature-level;
- intermediate or representation-level;
- late or decision-level;
- network-based;
- latent-variable or model-based;
- another explicitly defined strategy.

Record the method, software version, parameterization,
normalization, scaling, and assumptions.

Explain why the selected method is appropriate for the data
structure and scientific question.

## 6. Validation and sensitivity

Where applicable, assess:

- stability to feature selection;
- sensitivity to normalization and scaling;
- sensitivity to missing-data handling;
- robustness to batch correction choices;
- contribution of each omics layer;
- performance on held-out or independent data;
- agreement with independent biological evidence.

Do not treat successful integration or a shared association as
proof of a causal molecular mechanism.

## 7. Reporting

Separate layer-specific findings from integrated findings.

The final report should state:

- sample overlap across layers;
- layer-specific QC;
- feature mapping;
- missingness;
- integration method;
- model assumptions;
- parameter choices;
- validation strategy;
- sensitivity analyses;
- limitations.

## 8. Limitations

The cited review surveys a range of methods but does not establish
one universally superior integration strategy.

Method selection must follow the study design, data structure,
scientific objective, and validation evidence.
