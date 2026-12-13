# Bioinformatics Research Quality, Standardization and Reproducibility Framework (BRQSRF)

**A modular, evidence-aware reference for planning, conducting, documenting, and reporting bioinformatics research.**

[![Status: public development draft](https://img.shields.io/badge/status-public%20development%20draft-orange)]()
[![Version](https://img.shields.io/badge/version-0.1.0-blue)]()
[![License: CC BY 4.0](https://img.shields.io/badge/Docs-CC%20BY%204.0-lightgrey)]()

> **Status notice.** This repository is a proposed methodological framework in public development. It is not an accredited, consensus-approved, or empirically validated standard. It has not yet undergone formal Delphi consensus, multi-project validation, or independent external evaluation. Use expert judgement and the applicable primary requirements for every project.

## 1. What BRQSRF is for

BRQSRF is intended to be a **reusable master reference** from which a researcher can derive a project-specific methodological blueprint. It is not a universal pipeline and does not prescribe one tool, threshold, statistical model, or workflow for every biological question.

For each new project, use this repository to:

1. define the research question, estimand, hypothesis, and intended inference;
2. characterize the study design, experimental unit, sampling structure, and data provenance;
3. identify applicable legal, ethical, repository, journal, domain-standard, and evidence-based requirements;
4. select and justify suitable computational and statistical methods;
5. plan quality control, validation, sensitivity analyses, and interpretation;
6. make the workflow traceable and computationally reproducible;
7. prepare transparent Methods, Results, limitations, and data/code availability statements.

The central traceability chain is:

**Research question → Requirement/source → Decision → Implementation → Evidence → Interpretation → Report**

## 2. What is included

| Area | Repository content |
|---|---|
| Core framework | Seven operational dimensions, cross-cutting mechanisms, lifecycle workflow |
| Evidence governance | S1–S6 source classes, applicability scope, compliance status |
| Study methodology | Question, design, sampling, units, confounding, power/precision |
| Data lifecycle | Acquisition, metadata, QC, preprocessing, provenance, access |
| Analysis | Computational methods, statistical inference, multiplicity, uncertainty |
| Reproducibility | Workflow, environments, versioning, provenance, archival |
| Modality modules | Bulk RNA-seq, single-cell, genomics, epigenomics, metagenomics, proteomics/metabolomics, multi-omics, predictive modelling, structural/systems biology |
| Reporting | Methods template, reporting map, limitations, final review |
| Reusable assets | Project blueprint, decision log, conflict register, standards register, QC plan, analysis plan, reporting checklist |

## 3. Start here

1. Read [`docs/01-framework-overview.md`](docs/01-framework-overview.md).
2. Follow [`docs/02-project-lifecycle.md`](docs/02-project-lifecycle.md).
3. Complete [`templates/project-intake.md`](templates/project-intake.md).
4. Build a project-specific blueprint using [`templates/project-blueprint.md`](templates/project-blueprint.md).
5. Select the relevant modality modules in [`modules/`](modules/).
6. Populate the registers in [`templates/`](templates/).
7. Before analysis, freeze the analysis plan and record which decisions are prospective versus post hoc.
8. At reporting, use [`templates/methods-template.md`](templates/methods-template.md) and [`templates/final-review.md`](templates/final-review.md).

## 4. Repository architecture

```text
BRQSRF/
├── README.md
├── CITATION.cff
├── LICENSE
├── CHANGELOG.md
├── CONTRIBUTING.md
├── GOVERNANCE.md
├── ROADMAP.md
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
│   └── 11-core-control-matrix.md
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
│   └── final-review.md
└── references/
    ├── annotated-bibliography.md
    └── source-registry.csv
```

## 5. Evidence and requirement classes

BRQSRF distinguishes the **source of a requirement** from its **scope and applicability**:

| Code | Source class | Meaning |
|---|---|---|
| S1 | Legal, ethical, contractual | Applicable law, ethics approval, consent, data-use agreement, contract |
| S2 | Repository/database | Requirements of a named repository or database |
| S3 | Journal/publisher | Requirements of the named target journal or publisher |
| S4 | Published domain standard/specification | A domain-specific standard or specification; its formal status must be stated accurately |
| S5 | Evidence-supported recommendation | A specific recommendation supported by an identifiable and relevant source |
| S6 | Framework proposal | A BRQSRF-proposed control; not an external requirement or established consensus |

**S4 does not mean every cited document is formally accredited.** A proposal such as MINSEQE must be labelled as a proposal. A published community specification, a consortium guideline, a repository checklist, and a formal standard are not interchangeable.

A recommendation without a specific supporting source is S6, not S5. Applicability must be assessed separately for each project.

## 6. Important methodological safeguards

- Define the biological/experimental unit before choosing the statistical model.
- Do not treat technical replicates, repeated measures, cells, reads, or image fields as independent biological replicates unless the design and inferential target justify that treatment.
- Distinguish exploratory from confirmatory analyses.
- Avoid selecting thresholds solely because they produce attractive results.
- Record whether a decision was made before or after outcome inspection.
- Avoid data leakage in predictive modelling; split data at the level that matches the intended generalization target.
- Distinguish internal validation from genuinely external validation.
- Report effect sizes and uncertainty, not only p-values or binary significance.
- Treat QC thresholds as context-dependent unless an applicable source specifies otherwise.
- Preserve raw inputs where lawful and feasible; record transformations and checksums.
- FAIR does not mean unrestricted public release. Controlled access can be appropriate.
- Checklist completion is not proof of scientific validity.

## 7. Citation and release strategy

This repository includes `CITATION.cff` so GitHub can display citation metadata. It intentionally contains **no DOI yet**. Do not cite a placeholder DOI.

Recommended release process:

1. Create a public GitHub repository and upload the contents of this archive.
2. Review author name, license, references, and the repository URL.
3. Enable the GitHub–Zenodo integration.
4. Create a versioned GitHub Release only after the release contents are frozen.
5. Confirm that Zenodo has archived that exact release and issued a version DOI.
6. Add the DOI to `CITATION.cff` and the README in a subsequent repository commit; retain the Zenodo concept DOI for citing the project across versions.
7. Cite the exact version used in each paper, not the moving `main` branch.

GitHub documentation on Zenodo archiving: https://docs.github.com/en/repositories/archiving-a-github-repository/referencing-and-citing-content  
GitHub citation-file documentation: https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-citation-files

## 8. Suggested citation

Until a DOI is issued, cite the versioned repository URL and access date:

> Mosallanejad, A. (2026). *Bioinformatics Research Quality, Standardization and Reproducibility Framework (BRQSRF)* (Version 0.1.0). Public GitHub repository (repository URL to be added after creation).

After Zenodo issues a DOI, replace the repository URL citation with the DOI for the exact release.

## 9. License, authorship, and reuse

The original BRQSRF documentation and templates authored for this project are released by the author under **Creative Commons Attribution 4.0 International (CC BY 4.0)**. Copyright notice: © 2026 Amin Mosallanejad. Reuse and adaptation are permitted under the license terms with appropriate attribution.

This license applies only to original project material for which the author holds the necessary rights. Third-party standards, checklists, logos, figures, datasets, and articles are not relicensed by this notice and remain subject to their own licenses, terms, and attribution requirements. This repository links to third-party resources rather than intentionally reproducing protected content. See `LICENSE` for the license identifier and canonical legal code.

## 10. Known limitations and open questions

- BRQSRF has not yet been prospectively evaluated in a real-world project through a documented pilot.
- The modality modules are **planning scaffolds**. They are not complete, validated, step-by-step protocols and do not prescribe universal tools or thresholds.
- The reusable templates are starting points; each project must adapt them to its design, data, governance, and reporting requirements.
- No formal Delphi process, independent external review, inter-reviewer agreement study, or multi-project validation has been completed.
- The source registry is a curated starting set, not an exhaustive or continuously synchronized catalogue. Users must verify the current version, applicability, and status of external requirements before use.
- The framework has not been assessed as a whole for usability, burden, or effectiveness across research groups.

**Open questions for community feedback**
1. Which controls are unclear, redundant, or difficult to operationalize in real projects?
2. Which modality-specific topics need dedicated modules or deeper treatment?
3. What evidence should be required before a proposed S6 control can be promoted or revised?
4. Which evaluation measures best capture usefulness, burden, and inter-reviewer consistency?
5. How should the framework represent conflicts between requirements from different authorities without implying a universal hierarchy?

A first pilot evaluation and independent review are planned future activities; their absence does not imply validation.

## 11. Contributing and validation

The framework should evolve through documented issues, evidence review, domain-expert feedback, real-project case studies, and versioned changes. See [`CONTRIBUTING.md`](CONTRIBUTING.md), [`GOVERNANCE.md`](GOVERNANCE.md), and [`ROADMAP.md`](ROADMAP.md).

**Current maturity:** structured proposal; not yet empirically validated. The first major research milestone should be a transparent pilot evaluation across heterogeneous projects, followed by independent expert review.
