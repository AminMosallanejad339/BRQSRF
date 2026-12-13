# Modality module: Metagenomics and microbiome sequencing


> **Development status:** This module is a preliminary planning scaffold for the BRQSRF public development draft. It is not a complete or empirically validated protocol. Verify current domain-specific standards, repository requirements, and primary sources before applying it.
## Design and metadata
Define specimen type, environment/host, sampling location and time, collection/storage, extraction protocol, negative/positive controls, batch, and biological unit. Use the relevant MIxS checklist or current GSC guidance when applicable.

## Data and contamination
Record sequencing strategy, marker-gene versus shotgun design, host depletion, controls, contamination assessment, and sample provenance. Include extraction and library blanks where relevant to the study design.

## Processing
Document read QC, host filtering, denoising/assembly, taxonomic assignment, reference database and release, functional profiling, and software versions. Database choice and version can materially affect results.

## Statistical analysis
Account for compositionality, sparsity, repeated measures, covariates, and confounding. State the estimand and method assumptions. Avoid treating relative abundance as absolute abundance without appropriate measurement or model.

## Reporting
Provide sampling metadata, negative controls, database versions, sequence processing, feature definitions, normalization, statistical model, multiplicity, and limitations.

## Additional evidence and reporting resources (v0.1.1)

### STREAMS reporting guidance
For studies within its stated scope, consult the STREAMS Consensus Statement (Kelliher et al., 2025; DOI: https://doi.org/10.1038/s41564-025-02186-2). It contains 67 reporting items and covers environmental (terrestrial, aquatic, atmospheric and engineered), synthetic, and non-human host-associated microbiomes. The authors describe it as a reflective framework, not a set of strict requirements. Do not generalize its scope to human host-associated microbiome studies without a separate applicable source.

Record which items apply, where they are addressed, and reasons for omissions. Treat this as a reporting aid, not a universal checklist.

### Low-biomass contamination
For low-biomass studies, consult Fierer et al. (2025), *Guidelines for preventing and reporting contamination in low-biomass microbiome studies* (DOI: https://doi.org/10.1038/s41564-025-02035-2). Document relevant collection and handling controls, extraction/library blanks, batch/reagent information, contamination assessment, and sensitivity to contaminant-removal decisions. Select controls according to biomass, sample type and design; do not infer one universal threshold or removal algorithm.

These sources are context-specific guidance, not universal requirements. See REF-012 and REF-013 in the source registry.
