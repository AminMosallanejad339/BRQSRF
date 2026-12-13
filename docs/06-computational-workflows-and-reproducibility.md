# 6. Computational workflows and reproducibility

## 6.1 Workflow specification

For every workflow step, capture:
- purpose;
- input files and required metadata;
- output files and expected schema;
- software/tool and exact version;
- reference genome/database/annotation and release;
- command, parameters, and configuration;
- execution date and workflow revision;
- logs, exit status, and QC metrics;
- dependencies and environment.

## 6.2 Workflow engineering

Prefer modular, parameterized, version-controlled workflows. Where suitable, use workflow systems such as Nextflow or Snakemake and community-maintained pipeline ecosystems. Pin software/container versions where feasible and document external resources that cannot be pinned.

A workflow is not reproducible merely because a script is present. Inputs, references, dependencies, configuration, execution instructions, and expected outputs must be described.

## 6.3 Environments

Document:
- operating system and architecture;
- language/runtime versions;
- package and tool versions;
- environment lockfiles or containers;
- external reference resources;
- hardware or accelerator requirements where material;
- random seeds and nondeterministic components.

## 6.4 Provenance and audit trail

Keep:
- version-control history;
- run manifests;
- command/configuration snapshots;
- logs and QC summaries;
- checksums;
- decision log and deviations;
- data and software accessions;
- release identifiers.

For packaging research objects and their metadata, consider RO-Crate where its model is appropriate. Do not imply that adopting one packaging format alone guarantees reproducibility.

## 6.5 Re-execution and verification

At minimum, test the documented workflow on a clean environment or a representative subset. Compare expected outputs using scientifically appropriate tolerances. Some computations are nondeterministic or sensitive to hardware/software; describe the expected reproducibility level and known sources of variation.
