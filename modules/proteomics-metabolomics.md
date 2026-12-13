# Modality module: Proteomics and metabolomics


> **Development status:** This module is a preliminary planning scaffold for the BRQSRF public development draft. It is not a complete or empirically validated protocol. Verify current domain-specific standards, repository requirements, and primary sources before applying it.
## Design and acquisition
Define sample type, biological unit, collection and storage, extraction, instrument/platform, acquisition mode, batch/randomization, pooled QC samples, blanks, internal standards, and technical replication.

## Data processing
Document raw file format, vendor/open conversion, search or feature-detection software, database/library version, parameters, identification confidence criteria, quantification, normalization, missingness handling, and annotation.

## QC
Use platform- and assay-specific measures: mass accuracy, retention time, peak shape, signal drift, identification rates, pooled-QC variability, blanks, carryover, and internal-standard performance as relevant. Thresholds must be justified in context.

## Statistics and interpretation
Address batch drift, missing-not-at-random concerns, multiple testing, compositional or log-scale assumptions, pathway enrichment bias, and identification uncertainty. Distinguish putative annotations from confirmed identities.

## Reporting
Report acquisition settings, standards, database/library versions, feature/protein/metabolite identification criteria, missing-data strategy, normalization, statistical model, and access to raw and processed data.

## Additional evidence and reporting resources (v0.1.1)

For mass-spectrometry-based metabolomics, consult Alseekh et al. (2021), *Mass spectrometry-based metabolomics: a guide for annotation, quantification and best reporting practices* (DOI: https://doi.org/10.1038/s41592-021-01197-1). This methodological perspective addresses annotation, quantification and reporting for MS-based metabolomics; do not automatically generalize it to NMR or other platforms.

Distinguish a detected feature, putative annotation and confidently identified metabolite. Report the evidence supporting identification, acquisition and chromatography conditions, QC samples/internal standards, feature processing, quantification, normalization, missingness and uncertainty.

For proteomics, select the reporting specification and repository requirements according to acquisition and quantification strategy. This module does not designate one universal proteomics standard. Verify the primary specification and current release before recording it as a project requirement.

See REF-015 in the source registry.
