# Modality module: Multi-omics integration


> **Development status:** This module is a preliminary planning scaffold for the BRQSRF public development draft. It is not a complete or empirically validated protocol. Verify current domain-specific standards, repository requirements, and primary sources before applying it.
Multi-omics projects require quality assessment within each layer and across layers. Integration cannot repair poor design, non-overlapping samples, incompatible time points, or unrecognized batch effects.

## Additional controls

| ID | Control | Evidence |
|---|---|---|
| MO1 | Define the biological rationale and integration question | Conceptual model |
| MO2 | Map sample, subject, and specimen identifiers across layers | Cross-layer mapping table |
| MO3 | Record temporal alignment and sample collection differences | Sampling timeline |
| MO4 | Assess QC and coverage separately for each layer | Layer-specific QC reports |
| MO5 | Characterize missingness and incomplete layer coverage | Missingness report |
| MO6 | Document normalization/scaling within each layer | Code and methods |
| MO7 | Justify early, intermediate, or late integration strategy | Method rationale |
| MO8 | Assess sensitivity to integration choices | Sensitivity analysis |
| MO9 | Separate layer-specific findings from integrated findings | Distinct result tables |
| MO10 | Validate shared signals and biological interpretation | Independent/orthogonal evidence |

## Methodological choices
Describe whether integration is feature-level, sample-level, latent-variable, network-based, or model-based. Explain assumptions, scaling, missing-data handling, batch treatment, and how each layer contributes to the final inference.

## Reporting
Report the sample overlap, layer-specific QC, feature mapping, integration method, parameterization, sensitivity, and validation. Do not imply that a shared association establishes a causal molecular mechanism.
