# 13. BRQSRF pilot implementation protocol

## 13.1 Purpose and status

This protocol describes a prospective, formative evaluation of BRQSRF in real bioinformatics projects. It is a BRQSRF development proposal, not a validated evaluation instrument or an ethics determination.

The purpose of the pilot is to assess whether the framework is understandable, applicable, traceable, feasible, and useful during project planning, analysis, and reporting. The pilot is not designed to prove that BRQSRF improves scientific validity or research outcomes.

No pilot is claimed to have been completed as part of release 0.1.1.

## 13.2 Pilot scope

Where feasible, apply BRQSRF prospectively to 3–5 projects with meaningfully different data modalities or study designs. A practical pilot set could include:
- bulk RNA-seq or another bulk sequencing study;
- single-cell or spatial omics study;
- metagenomics or microbiome study;
- variant analysis or another genomics workflow;
- proteomics, metabolomics, or multi-omics project.

The pilot set should reflect actual access and expertise. Do not select projects solely to make the framework appear successful. Record project eligibility and reasons for inclusion or exclusion.

## 13.3 Roles

For each pilot:
- **Project lead:** responsible for the scientific project and approval of project records.
- **BRQSRF user:** applies the framework and records decisions, applicability, evidence, and time burden.
- **Independent reviewer (if available):** independently assesses a subset of controls without seeing the first reviewer's ratings.
- **Pilot coordinator:** maintains the evaluation log and ensures that reports are de-identified.

One person may hold more than one role in a small pilot, but this limitation should be disclosed.

## 13.4 Procedure

### Step 1 — Register the pilot

Before applying BRQSRF, record:
- a non-identifying project code;
- broad study type and modality;
- prospective or retrospective use;
- project stage at entry;
- intended use of BRQSRF;
- participating roles;
- date and BRQSRF version.

Do not place project names, participant identifiers, sample identifiers, unpublished sensitive findings, or restricted data in the public repository.

### Step 2 — Define the project context

Use the project-intake and project-blueprint templates. Define the research question, intended inference, study design, experimental unit, data modalities, governance constraints, and target reporting context.

### Step 3 — Assess applicability

For each relevant core control, record one of:
- applicable;
- not applicable, with reason;
- not assessable from available information;
- applicability unresolved.

Do not force every control onto every project. Record the reason for exclusions and unresolved cases.

### Step 4 — Assess source and implementation status

For applicable controls, record:
- source class (S1–S6);
- exact source and version, where relevant;
- project-specific decision;
- implementation status (implemented, partially implemented, not implemented, deferred, or not assessable);
- evidence location in the secure project record;
- any conflict or deviation and its rationale.

A control marked implemented should have traceable evidence. A citation alone is not evidence of implementation.

### Step 5 — Record feasibility and burden

Record approximate time spent applying BRQSRF by lifecycle stage. Identify duplicated work, unclear terms, excessive burden, missing guidance, and controls that require specialist expertise. Record whether the burden was expected or unexpected.

### Step 6 — Review and reporting

Where feasible, have a second reviewer independently assess a predefined subset of controls. Record disagreements, resolution, and whether ambiguity came from the control wording, source applicability, missing project information, or reviewer interpretation.

At project completion or a defined checkpoint, complete the pilot evaluation template and prepare a de-identified summary.

## 13.5 Evaluation domains

The pilot should assess at least:

1. **Applicability:** proportion of reviewed controls rated applicable, not applicable, unresolved, or not assessable.
2. **Coverage:** important project-specific requirements or decisions not represented by the framework.
3. **Clarity:** ambiguous, overlapping, or difficult-to-interpret controls.
4. **Traceability:** whether decisions can be traced to sources, implementation evidence, and reporting.
5. **Feasibility:** time burden, expertise required, and workflow disruption.
6. **Reproducibility support:** whether another qualified person can understand the recorded workflow and decisions.
7. **Reporting support:** whether key methods, limitations, and availability statements can be assembled from project records.
8. **User experience:** perceived usefulness, burden, and suggested changes.

Report denominators and missing observations. Do not collapse all domains into a single score unless a scoring model is separately justified and evaluated.

## 13.6 Suggested descriptive measures

Possible descriptive measures include:
- applicable controls / controls assessed;
- unresolved applicability decisions / controls assessed;
- implemented applicable controls / applicable controls;
- controls lacking traceable evidence / implemented controls;
- median and range of application time by lifecycle stage;
- number and type of wording ambiguities;
- number of newly identified project requirements;
- reviewer agreement, with the statistic and denominator stated where a second reviewer is used.

These are formative descriptive measures, not validated psychometric scales or universal acceptance thresholds. Avoid claiming effectiveness from a small convenience sample.

## 13.7 Data protection and ethics

Before using project records, determine whether institutional ethics, data-protection, contractual, repository, or other approvals are required. This protocol does not replace those determinations.

Keep participant-level data, direct identifiers, sample-level sensitive metadata, unpublished confidential results, credentials, and restricted datasets in approved project storage. The public BRQSRF repository should contain only generic templates, synthetic examples, and approved de-identified or aggregated pilot summaries.

Do not upload identifiable or confidential information to public issues, pull requests, or repository files. A de-identified project code should not be linkable to a person in the public repository.

## 13.8 Analysis and interpretation

Summarize quantitative measures descriptively. Analyze free-text feedback using a documented coding approach; where possible, have a second reviewer check a subset of coded comments.

Separate:
- observations from the pilot;
- interpretations by the project team;
- proposed changes to BRQSRF;
- limitations and unresolved questions.

A small pilot can identify usability problems and generate hypotheses. It cannot establish universal validity, reliability, or effectiveness.

## 13.9 Reporting the pilot

A pilot report should include:
- pilot objectives and protocol version;
- project selection and broad modality characteristics;
- BRQSRF version and modules used;
- roles and reviewer independence;
- missing data and deviations from protocol;
- applicability and implementation summaries with denominators;
- time burden and user feedback;
- ambiguities, missing controls, and conflicts;
- changes proposed and their evidence basis;
- limitations, including selection bias and small sample size.

Do not disclose project-specific information without authorization. Obtain appropriate permissions before publishing case studies or quotations.

## 13.10 Decision rules for framework revision

Do not change a control solely because one pilot user dislikes it. Review proposed revisions against:
- repeated observations across projects;
- primary source and current status;
- scientific rationale;
- scope and applicability;
- feasibility and burden;
- risk of weakening an important safeguard;
- impact on control identifiers and templates.

Record accepted, rejected, and deferred changes in issues or pull requests and the changelog. Retain unresolved disagreements transparently.

## 13.11 Limitations

This protocol is a proposed formative evaluation plan. It has not itself been validated. The number and diversity of projects may be limited by access and resources. Pilot findings should be interpreted as context-dependent evidence for refinement, not as proof that BRQSRF is a universal or validated standard.
