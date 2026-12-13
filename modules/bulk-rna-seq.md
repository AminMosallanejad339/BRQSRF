# Modality module: Bulk RNA-seq


> **Development status:** This module is a preliminary planning scaffold for the BRQSRF public development draft. It is not a complete or empirically validated protocol. Verify current domain-specific standards, repository requirements, and primary sources before applying it.
**Scope:** bulk transcriptome sequencing. This module is a planning scaffold, not a universal pipeline or fixed threshold set.

## 1. Design
- Define the biological question and primary contrast.
- Identify the biological unit and independent biological replicates.
- Record paired, blocked, longitudinal, factorial, or nested structure.
- Identify batch variables and avoid confounding them with condition.
- Document inclusion/exclusion criteria and sample-size rationale.

## 2. Data and metadata
- Preserve raw reads and quality scores where available and permitted.
- Maintain sample-to-file relationships and condition/covariate metadata.
- Record organism, genome build, annotation release, library strategy, strandedness, read layout, sequencing platform, and protocol.
- Consult MINSEQE and repository-specific requirements; MINSEQE is a proposal for standards, not an accredited universal mandate.

## 3. Processing choices
Choose and justify:
- genome- or transcriptome-based quantification;
- alignment-based or lightweight/pseudo-alignment strategy;
- reference and annotation version;
- adapter/quality handling;
- gene/transcript quantification unit;
- filtering and normalization;
- QC metrics at raw-read, mapping, quantification, and sample levels.

No single pipeline is suitable for all RNA-seq applications. Selection depends on assay, design, organism, reference quality, and inference.

## 4. Statistical analysis
- Match model to design (paired/repeated measures, blocking, covariates).
- Do not count technical replicates as independent biological samples.
- Use an appropriate count model or other justified framework.
- Specify contrasts, multiplicity correction, effect-size reporting, and diagnostics.
- Assess batch confounding and sensitivity to key choices.

Illustrative paired design: if the same subjects are measured under two conditions, the subject is the independent unit. A model such as `~ subject + condition` may be appropriate for a compatible method and design; it is not a universal formula.

## 5. Reporting
Report sample counts, biological units, read layout, library strategy, reference/annotation versions, software and parameters, QC/exclusions, normalization, statistical model, contrasts, multiplicity, effect sizes, uncertainty, data/code accessions, and limitations.

## Core sources
- Conesa et al. (2016), RNA-seq best-practice review, DOI: https://doi.org/10.1186/s13059-016-0881-8
- MINSEQE v1.0 (2012), proposal for standards: https://doi.org/10.5281/zenodo.5706412
- ENCODE RNA-seq standards: use the exact applicable document/revision and study scope; do not combine numerical thresholds from different revisions.
