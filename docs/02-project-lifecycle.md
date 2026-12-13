# 2. Project lifecycle: idea to report

## Stage 1 — Research conception and feasibility

Define:
- biological or biomedical problem;
- research gap and rationale;
- primary question and, where appropriate, hypothesis;
- exploratory or confirmatory intent;
- target population/system and context;
- intended estimand or target quantity;
- primary outcome and secondary outcomes;
- data availability, access, quality, and provenance;
- computational, personnel, time, and funding constraints;
- ethical and legal feasibility.

**Gate 1 deliverables:** project intake, question statement, feasibility note, initial risk register.

## Stage 2 — Requirements and evidence discovery

Identify and record:
1. applicable legislation, ethics approvals, consent, contracts, and data-use agreements;
2. target repository/database requirements;
3. target journal/publisher instructions;
4. domain-specific standards and specifications;
5. reporting guidelines appropriate to the study type;
6. evidence-supported methodological recommendations.

For each source record exact title, issuing body, version/date, URL/DOI, status, scope, date checked, relevant controls, and conflicts. Discovery registries such as FAIRsharing and EQUATOR help locate resources; they do not themselves make every listed item mandatory.

**Gate 2 deliverables:** standards register, applicability assessment, conflict register.

## Stage 3 — Study design and data readiness

Specify:
- study design and sampling frame;
- biological/experimental unit and independent replication;
- repeated measures, pairing, clustering, batch structure;
- inclusion/exclusion criteria;
- covariates and potential confounders;
- sample-size, power, or precision rationale appropriate to the design;
- randomization and blinding where relevant;
- metadata dictionary and sample-to-file map;
- raw and processed data availability;
- QC plan and predefined exclusion criteria;
- privacy, access, and retention controls.

**Gate 3 deliverables:** protocol, data dictionary, sample sheet, analysis plan, QC plan.

## Stage 4 — Processing, analysis, and quality assurance

For each computational step:
- state input and output;
- identify tool, version, reference database/genome/annotation, parameters;
- record execution environment and workflow revision;
- define QC metrics and interpretation;
- preserve logs and provenance;
- document failures, exclusions, and deviations;
- assess statistical assumptions and model fit;
- handle multiplicity and uncertainty;
- conduct sensitivity or robustness analyses when justified;
- validate key findings using suitable independent or orthogonal evidence where feasible.

Do not use a QC metric as a universal pass/fail threshold without evidence for that context. A threshold can be a project decision (S6) if justified and transparently reported.

**Gate 4 deliverables:** workflow, logs, QC reports, analysis outputs, decision log, validation evidence.

## Stage 5 — Interpretation, reporting, sharing, and closeout

- separate observations from interpretation;
- distinguish primary from exploratory findings;
- report effect sizes and uncertainty;
- describe negative and inconclusive findings where relevant;
- link claims to results and evidence;
- disclose deviations from the plan;
- state data/code access conditions and persistent identifiers;
- complete the applicable reporting guideline;
- disclose ethics, funding, and conflicts;
- complete final compliance and limitations review;
- archive the exact code, environment, metadata, and documentation needed to reconstruct the work, subject to permissions.

**Gate 5 deliverables:** manuscript/report, supplementary files, data/code availability statement, final review, archived release.

## Decision branches

**If an applicable external requirement exists:** assess its source, status, version, and scope before implementation.

**If no applicable requirement exists:** choose a method based on scientific rationale and evidence; record it as S5 only when a specific source supports it, otherwise S6.

**If requirements conflict:** seek a compatible implementation first; if impossible, follow applicable authority and document the decision and consequences. Do not apply a simplistic universal ranking when legal, ethical, contractual, repository, and journal scopes differ.
