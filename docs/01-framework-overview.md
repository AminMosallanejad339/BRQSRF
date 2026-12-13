# 1. Framework overview

## 1.1 Purpose

BRQSRF provides a structured route for turning a research idea into a defensible, traceable, reproducible, and transparently reported bioinformatics project. Its primary function is to help researchers derive a project-specific methodological blueprint from a stable general reference.

It does not prescribe a single pipeline. The appropriate design and analysis depend on the biological question, study design, data-generating process, data quality, intended inference, and applicable requirements.

## 1.2 Seven operational dimensions

| Code | Dimension | Core questions |
|---|---|---|
| D | Research design | What is the question? What is the experimental unit? What inference is intended? |
| M | Data and metadata | Where did the data come from? What do samples and files represent? |
| P | Processing and computational analysis | How are raw inputs transformed? Which tools, references, and parameters are used? |
| A | Statistical analysis | What model matches the design? How are uncertainty and multiplicity handled? |
| R | Reproducibility and provenance | Can the computational process be reconstructed and inspected? |
| F | FAIR and data sharing | Can data and outputs be found, accessed appropriately, interoperated, and reused? |
| G | Reporting and documentation | Can readers understand what was planned, done, found, and limited? |

## 1.3 Cross-cutting mechanisms

**Traceability:** connect requirement → source → decision → implementation → evidence → report.

**Conflict management:** identify overlapping or incompatible requirements, assess their authority and scope, seek compatible solutions, and document unresolved conflicts.

**Quality assurance:** review data, methods, analysis, workflow, and reporting at defined checkpoints rather than only at project completion.

## 1.4 Core principles

1. Start with the research question and intended inference, not with a fashionable tool.
2. Distinguish the experimental unit from the observational or technical unit.
3. Separate exploratory from confirmatory analyses.
4. Treat data provenance and metadata as part of the scientific method.
5. Choose methods based on assumptions and design compatibility.
6. Record decisions, including decisions made after inspecting results.
7. Treat QC thresholds as context-dependent unless an applicable source specifies otherwise.
8. Make computational workflows inspectable and versioned.
9. Share data only within ethical, legal, contractual, and consent constraints.
10. Report limitations and uncertainty explicitly.
11. Do not interpret checklist completion as proof of validity.
12. Keep external requirements distinct from framework proposals.
