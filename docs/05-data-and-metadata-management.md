# 5. Data and metadata management

## 5.1 Data provenance

For every dataset record:
- source and persistent identifier/accession;
- provider and access date;
- original publication or project;
- license/terms of use;
- consent and access restrictions where applicable;
- raw versus processed status;
- transformations already applied;
- known exclusions, missingness, and limitations.

## 5.2 Metadata model

Maintain stable identifiers for project, subject/donor, specimen, sample, assay, library, run, file, and derived output as appropriate. Define relationships explicitly. Keep direct identifiers and sensitive metadata separate from analysis-ready data.

Use controlled vocabularies and domain-specific checklists where relevant. Examples include MINSEQE for high-throughput nucleotide sequencing experiment descriptions and MIxS for contextual metadata of sequenced samples. Always verify the current version and the precise checklist applicable to the sample type.

## 5.3 File integrity and organization

Recommended project practices:
- preserve original inputs where permitted;
- use immutable or versioned raw-data locations;
- calculate cryptographic checksums for transferred files;
- maintain a sample-to-file manifest;
- use machine-readable metadata (CSV/TSV, JSON, YAML, or domain-specific formats);
- distinguish raw, intermediate, and final outputs;
- document transformations and software versions;
- avoid manual spreadsheet edits without an audit trail.

## 5.4 Missingness and exclusions

Record missing values, failed samples, exclusions, and reasons. Define whether missingness is structural, technical, or biological when possible. Do not silently drop samples or features.

## 5.5 Sensitive data and access

Assess identifiability and re-identification risk, consent, data-use agreements, institutional policy, and applicable law before sharing. Public metadata may still disclose sensitive information. FAIR does not require public access to sensitive data; access can be mediated or controlled while supporting findability and clear access conditions.
