# Modality module: Single-cell RNA-seq


> **Development status:** This module is a preliminary planning scaffold for the BRQSRF public development draft. It is not a complete or empirically validated protocol. Verify current domain-specific standards, repository requirements, and primary sources before applying it.
## 1. Design and experimental units
- Record donors/individuals, specimens, conditions, time points, batches, and cells per sample.
- Define the biological unit for population-level inference.
- Avoid treating thousands of cells from a small number of donors as thousands of independent biological replicates.
- Record multiplexing, hashing, pooling, and sample-demultiplexing strategy.

## 2. Data and preprocessing
Document raw data availability, chemistry/platform, genome and annotation versions, cell barcode/UMI processing, reference construction, ambient RNA handling, cell calling, and software versions.

## 3. QC and filtering
Predefine and report metrics such as detected features, UMI counts, mitochondrial/ribosomal fractions where relevant, doublet scores, ambient RNA indicators, and sample-level QC. Thresholds depend on tissue, cell type, protocol, and biological context; justify them rather than copying universal cutoffs.

## 4. Analysis
Describe normalization, feature selection, dimensionality reduction, integration/batch correction, clustering, annotation, differential abundance, differential expression, trajectory or regulatory analysis as applicable. Separate descriptive cell-level analyses from donor-level inference.

For condition comparisons, consider methods that respect donor/sample structure, including pseudobulk or suitable mixed/hierarchical models where appropriate. Method choice must follow the design and estimand.

## 5. Validation and reporting
Report cell and donor counts at each stage, filtering, batch handling, annotation evidence, marker selection, model unit, software, reference, and sensitivity analyses. Validate key cell identities or biological claims with independent evidence when feasible.

## Core source
Luecken & Theis (2019), *Current best practices in single-cell RNA-seq analysis*, DOI: https://doi.org/10.15252/msb.20188746. Check for newer method-specific literature and current platform guidance.
