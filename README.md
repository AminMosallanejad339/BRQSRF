# Bioinformatics Research Quality, Standardization and Reproducibility Framework (BRQSRF)

**A modular, evidence-aware framework for planning, conducting, documenting, and reporting bioinformatics research.**

<p align="center">   <img src="assets/BRQSRF-overview-poster.png" alt="BRQSRF overview poster illustrating the framework's purpose, seven operational dimensions, cross-cutting mechanisms, and S1–S6 evidence classification" width="100%" /> </p>

<p align="center">   <em>An overview of the BRQSRF methodological framework.</em> </p>



> **Status notice.** BRQSRF is a proposed methodological framework in public development. It is not an accredited, consensus-approved, or empirically validated standard. It has not undergone formal Delphi consensus, independent external evaluation, or prospective multi-project validation. Version 0.1.1 is intended to support structured pilot use and community review. Use expert judgement and the primary requirements applicable to each project.

## What BRQSRF is

BRQSRF is a reusable master reference from which researchers can derive a project-specific methodological blueprint. It is not a universal pipeline and does not prescribe one tool, threshold, statistical model, or workflow for every biological question.

Its seven operational dimensions are:

- **D** — Research Design
- **M** — Data and Metadata
- **P** — Processing and Computational Analysis
- **A** — Statistical Analysis
- **R** — Reproducibility and Provenance
- **F** — FAIR and Data Sharing
- **G** — Reporting and Documentation

Cross-cutting mechanisms include traceability, conflict management, and quality assurance.

The central traceability chain is:

**Research question → Requirement/source → Decision → Implementation → Evidence → Interpretation → Report**

## Start here

1. Read [Framework overview](docs/01-framework-overview.md).
2. Follow the [project lifecycle](docs/02-project-lifecycle.md).
3. Complete [project intake](templates/project-intake.md).
4. Build a [project blueprint](templates/project-blueprint.md).
5. Select relevant [modality modules](modules/).
6. Populate the [project templates](templates/).
7. Record prospective and post hoc decisions separately.
8. Use the reporting and final-review templates before publication.

For an initial real-world pilot, read the [Pilot implementation protocol](docs/13-pilot-implementation-protocol.md) and use the [Pilot evaluation template](templates/pilot-evaluation.md).

## Repository architecture

```
BRQSRF/
├── README.md
├── CITATION.cff
├── LICENSE
├── CHANGELOG.md
├── CONTRIBUTING.md
├── GOVERNANCE.md
├── ROADMAP.md
├── PRE_RELEASE_CHECKLIST.md
├── PUBLIC_RELEASE_GATE.md
├── assets/
│   └── BRQSRF-overview-poster.png
├── scripts/
│   ├── generate-manifest.ps1
│   ├── verify-manifest.ps1
│   └── rewrite-history-private-email.ps1
├── docs/
│   ├── 01-framework-overview.md
│   ├── 02-project-lifecycle.md
│   ├── 03-source-classification-and-evidence.md
│   ├── 04-study-design-and-statistical-reasoning.md
│   ├── 05-data-and-metadata-management.md
│   ├── 06-computational-workflows-and-reproducibility.md
│   ├── 07-validation-and-quality-assurance.md
│   ├── 08-reporting-and-publication.md
│   ├── 09-ethics-governance-and-fair.md
│   ├── 10-limitations-and-evaluation.md
│   ├── 11-core-control-matrix.md
│   ├── 12-reference-version-maintenance.md
│   └── 13-pilot-implementation-protocol.md
├── modules/
│   ├── bulk-rna-seq.md
│   ├── single-cell-rna-seq.md
│   ├── genomics-variant-analysis.md
│   ├── epigenomics.md
│   ├── metagenomics.md
│   ├── proteomics-metabolomics.md
│   ├── multi-omics.md
│   ├── predictive-modelling.md
│   └── structural-and-systems-biology.md
├── templates/
│   ├── README.md
│   ├── project-intake.md
│   ├── project-blueprint.md
│   ├── decision-log.csv
│   ├── conflict-register.csv
│   ├── standards-register.csv
│   ├── metadata-dictionary.csv
│   ├── qc-plan.md
│   ├── statistical-analysis-plan.md
│   ├── methods-template.md
│   ├── final-review.md
│   └── pilot-evaluation.md
└── references/
    ├── annotated-bibliography.md
    └── source-registry.csv
```

## Evidence classes

BRQSRF distinguishes the source of a requirement from its scope and applicability:

| Code | Source class                            | Meaning                                                      |
| ---- | --------------------------------------- | ------------------------------------------------------------ |
| S1   | Legal, ethical, contractual             | Applicable law, ethics approval, consent, data-use agreement, contract |
| S2   | Repository/database                     | Requirements of a named repository or database               |
| S3   | Journal/publisher                       | Requirements of the named target journal or publisher        |
| S4   | Published domain standard/specification | State exact formal or proposed status; these are not interchangeable |
| S5   | Evidence-supported recommendation       | A specific recommendation supported by an identifiable, relevant source |
| S6   | Framework proposal                      | A BRQSRF-proposed control, not an external requirement or established consensus |

A recommendation without a specific supporting source remains S6. Applicability must be assessed separately for each project.

## Methodological safeguards

- Define the biological/experimental unit before choosing the statistical model.
- Do not treat technical replicates, repeated measures, cells, reads, or image fields as independent biological replicates unless the design and inferential target justify it.
- Distinguish exploratory from confirmatory analyses.
- Avoid selecting thresholds solely because they produce attractive results.
- Record whether a decision was made before or after outcome inspection.
- Avoid data leakage in predictive modelling; split data at the level matching the intended generalization target.
- Distinguish internal from genuinely external validation.
- Report effect sizes and uncertainty, not only p-values.
- Treat QC thresholds as context-dependent unless an applicable source specifies otherwise.
- Preserve raw inputs where lawful and feasible; record transformations and checksums.
- FAIR does not mean unrestricted public release. Controlled access can be appropriate.
- Checklist completion is not proof of scientific validity.

## Reference maintenance

The canonical source of truth is [references/source-registry.csv](references/source-registry.csv), supported by the [annotated bibliography](references/annotated-bibliography.md). The reference-version maintenance policy is in [docs/12-reference-version-maintenance.md](docs/12-reference-version-maintenance.md).

Version-specific corrections in v0.1.1 include:

- GA4GH VRS stable release recorded as **2.1.0**; ballot/pre-release builds are not labelled stable.
- RO-Crate 1.3 recorded as the current long-term release, while 1.1 is retained as a historical version.
- STREAMS scope and its status as a reflective reporting framework are stated explicitly.
- Low-biomass contamination guidance, single-cell review, MS-metabolomics guidance, and multi-omics review are integrated into the canonical registry and relevant modules.

The registry is a curated starting set, not an exhaustive systematic review. Verify current versions and applicability before use.

## Public release gate

Before changing repository visibility, follow [PUBLIC_RELEASE_GATE.md](PUBLIC_RELEASE_GATE.md) and complete every required verification. The presence of scripts or checklists does not mean the checks have passed.

## Citation

The repository includes [CITATION.cff](CITATION.cff). No DOI is claimed at this stage. Until a versioned archive is issued, cite the exact version and repository URL:

> Mosallanejad, A. (2026). *Bioinformatics Research Quality, Standardization and Reproducibility Framework (BRQSRF)* (Version 0.1.1). https://github.com/AminMosallanejad339/BRQSRF

A DOI should be added only after the exact version has been archived and Zenodo has issued it. Cite the exact version used, not the moving `main` branch.

## License, authorship, and reuse

Original BRQSRF documentation and templates authored for this project are released by Amin Mosallanejad under **Creative Commons Attribution 4.0 International (CC BY 4.0)**. Copyright © 2026 Amin Mosallanejad. See [LICENSE](LICENSE) and the [canonical legal code](https://creativecommons.org/licenses/by/4.0/legalcode).

The license applies only to original material for which the author holds the necessary rights. Third-party standards, specifications, checklists, logos, figures, datasets, and articles are not relicensed by this notice and remain subject to their own terms. Users must verify applicable permissions before reusing third-party material.

## Limitations and open questions

- BRQSRF has not yet been prospectively evaluated in a real-world project.
- Modality modules are planning scaffolds, not complete validated protocols.
- Templates are starting points and must be adapted to project context.
- No formal Delphi process, independent external review, inter-reviewer agreement study, or multi-project validation has been completed.
- The framework has not been assessed as a whole for usability, burden, or effectiveness across research groups.
- The source registry is not continuously synchronized and may become outdated.

Community feedback is welcome on unclear or redundant controls, missing modality coverage, evidence requirements for S6 controls, evaluation measures, and conflict management.

## Contributing and governance

See [CONTRIBUTING.md](CONTRIBUTING.md), [GOVERNANCE.md](GOVERNANCE.md), and [ROADMAP.md](ROADMAP.md). Substantive changes should include a rationale, applicability statement, source evidence, and traceable changelog entry.

**Current maturity:** structured public development draft, ready for carefully documented pilot use; not consensus-approved or empirically validated.
