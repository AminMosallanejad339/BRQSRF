# 11. Core control matrix

This matrix operationalizes the seven dimensions and ethics/governance. It is a **project-planning aid**, not a universal mandatory checklist. Unless a project-specific source supports a stronger classification, these proposed controls should be treated as S6. Assign a different source class only after verifying the exact source and applicability.

For each control record: applicability, status, source, rationale, evidence location, owner, and decision-log link.

| ID | Dimension | Review question / control | Typical evidence |
|---|---|---|---|
| D1 | Design | Is the research question and primary objective documented? | Dated protocol |
| D2 | Design | Is exploratory versus confirmatory intent stated? | Protocol/analysis plan |
| D3 | Design | Is the experimental/biological unit defined? | Design table |
| D4 | Design | Are biological and technical replicates distinguished? | Sample structure |
| D5 | Design | Are pairing, repeated measures, nesting, and clustering described? | Design diagram |
| D6 | Design | Are inclusion/exclusion criteria specified and justified? | Protocol/exclusion log |
| D7 | Design | Are relevant covariates and potential confounders identified? | Covariate table |
| D8 | Design | Is sample-size, power, precision, or feasibility rationale recorded? | Calculation/rationale |
| D9 | Design | Are randomization, blocking, and batch allocation documented where relevant? | Allocation plan |
| M1 | Data | Is the source, accession, provenance, and access date recorded? | Source register |
| M2 | Data | Are raw and processed data states distinguished? | Data inventory |
| M3 | Data | Is there a sample-to-file relationship table? | Manifest |
| M4 | Data | Are stable identifiers used for subjects, samples, assays, and files? | ID dictionary |
| M5 | Data | Are assay and protocol metadata sufficiently described? | Metadata sheet |
| M6 | Data | Are reference genome/database/annotation versions recorded? | Reference manifest |
| M7 | Data | Are checksums or equivalent integrity checks recorded where feasible? | Checksum file |
| M8 | Data | Are missingness, exclusions, and failed samples documented? | Missingness/exclusion log |
| M9 | Data | Are sensitive identifiers and access restrictions protected? | Governance record |
| P1 | Processing | Is each processing step defined with inputs and outputs? | Workflow diagram |
| P2 | Processing | Are tools, versions, parameters, and configurations recorded? | Run manifest |
| P3 | Processing | Are reference resources and releases pinned or identified? | Reference manifest |
| P4 | Processing | Are input and intermediate QC checkpoints defined? | QC reports |
| P5 | Processing | Are filtering/trimming/normalization decisions justified? | Decision log |
| P6 | Processing | Are failures, reruns, and deviations retained? | Execution logs |
| P7 | Processing | Is the workflow modular and executable from documented inputs? | Workflow code |
| P8 | Processing | Are outputs checked for expected format and completeness? | Validation report |
| A1 | Statistics | Does the model match the study design and experimental unit? | Statistical plan |
| A2 | Statistics | Are repeated measures, pairing, clustering, or random effects handled where needed? | Model specification |
| A3 | Statistics | Are covariates and confounders justified? | Model rationale |
| A4 | Statistics | Are assumptions and diagnostics assessed? | Diagnostic plots/reports |
| A5 | Statistics | Is missing-data handling described? | Analysis plan |
| A6 | Statistics | Is multiple testing addressed where relevant? | Analysis code/report |
| A7 | Statistics | Are effect sizes and uncertainty reported? | Results tables |
| A8 | Statistics | Are primary and exploratory analyses distinguished? | Analysis plan/report |
| A9 | Statistics | Are sensitivity analyses used for consequential uncertain choices? | Sensitivity report |
| R1 | Reproducibility | Is code under version control? | Repository URL/tag |
| R2 | Reproducibility | Are software dependencies and environment recorded? | Lockfile/container |
| R3 | Reproducibility | Are random seeds and nondeterministic steps described? | Config/run record |
| R4 | Reproducibility | Are commands, parameters, and logs retained? | Run manifest |
| R5 | Reproducibility | Can a clean or representative rerun be performed? | Re-execution record |
| R6 | Reproducibility | Are data lineage and derived outputs traceable? | Provenance map |
| R7 | Reproducibility | Is a versioned release/archival plan defined? | Release record |
| F1 | FAIR | Are outputs findable through stable identifiers/metadata where possible? | Accession/metadata |
| F2 | FAIR | Are access conditions and authentication requirements explicit? | Access statement |
| F3 | FAIR | Are formats and vocabularies interoperable where feasible? | Format/vocabulary record |
| F4 | FAIR | Are licenses and reuse conditions clear? | License/terms |
| F5 | FAIR | Are sensitive data shared only under authorized conditions? | Access approval |
| F6 | FAIR | Are data and metadata deposited in an appropriate repository when permitted? | Repository accession |
| F7 | FAIR | Are code and supplementary materials linked to the data/publication? | Code/data links |
| G1 | Reporting | Is the appropriate reporting guideline identified, if available? | Reporting map |
| G2 | Reporting | Are sample counts and exclusions reported at each stage? | Flow/table |
| G3 | Reporting | Are methods, versions, references, and parameters sufficiently described? | Methods |
| G4 | Reporting | Are statistical models, multiplicity, effect sizes, and uncertainty reported? | Methods/results |
| G5 | Reporting | Are decisions and deviations disclosed? | Decision log summary |
| G6 | Reporting | Are limitations and unresolved conflicts explicit? | Limitations section |
| G7 | Reporting | Are data/code availability statements accurate? | Availability statement |
| G8 | Reporting | Are funding, competing interests, and ethics disclosures complete? | Declarations |
| E1 | Ethics | Are applicable ethics approvals or exemptions documented? | Approval/exemption |
| E2 | Ethics | Does consent cover the proposed analysis and sharing? | Consent/data-use review |
| E3 | Ethics | Are privacy and re-identification risks assessed? | Risk assessment |
| E4 | Ethics | Are third-party licenses and data-use terms followed? | License review |
| E5 | Ethics | Are access, retention, and secure handling controls implemented? | Governance plan |

## Status interpretation

Use `Compliant`, `Partially compliant`, `Non-compliant`, `Not applicable (N/A)`, or `Under review`. For N/A, record the reason. Do not convert a completion percentage into a scientific quality score. Report critical legal/ethical failures separately; they must not be hidden by an aggregate percentage.

## Modality-specific extension

Apply the relevant module controls in addition to this core matrix. For multi-omics, add MO1–MO10 from `modules/multi-omics.md`. A modality-specific control should not be assumed applicable merely because the project is broadly described as omics.
