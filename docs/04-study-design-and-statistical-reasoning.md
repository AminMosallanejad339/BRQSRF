# 4. Study design and statistical reasoning

## 4.1 Research question

A useful question specifies:
- biological system or target population;
- exposure, intervention, condition, or comparison;
- outcome or molecular feature;
- time point or temporal structure;
- context and intended generalization.

Where relevant, distinguish a descriptive, explanatory, causal, association, differential, clustering, or prediction objective. These objectives imply different assumptions and validation requirements.

## 4.2 Units and replication

Explicitly distinguish:
- **experimental/biological unit:** independently assigned or sampled unit supporting biological inference;
- **observational unit:** entity measured;
- **technical replicate:** repeated measurement of the same biological material;
- **repeated measure:** multiple observations from the same unit over time/conditions;
- **nested or clustered observations:** e.g., cells within donors, reads within libraries, fields within specimens.

Do not inflate biological sample size by counting lower-level observations as independent units. For single-cell studies, donor/individual-level replication is often central to population-level inference; select methods that respect the sampling structure.

## 4.3 Confounding and batch

Identify variables associated with both the biological condition and measured outcome, as well as technical factors such as processing batch, library preparation, sequencing run, operator, site, and platform.

Where possible, prevent confounding through design (randomization, blocking, balanced allocation). Statistical adjustment cannot reliably recover an effect that is perfectly confounded with batch or otherwise unidentifiable.

## 4.4 Sample size, power, and precision

Document the rationale appropriate to the study objective and design. This may involve formal power analysis, precision/interval-width planning, feasibility constraints, or transparent justification based on prior data. State assumptions and limitations. Do not invent a universal minimum sample size.

## 4.5 Statistical analysis plan

Pre-specify, where feasible:
- primary and secondary outcomes;
- model family and link function;
- fixed and random effects;
- covariates and interaction terms;
- handling of repeated measures and clustering;
- missing-data strategy;
- normalization/transformation;
- outlier policy;
- multiplicity control;
- effect-size and uncertainty reporting;
- diagnostic checks;
- sensitivity analyses;
- software and version.

For exploratory analyses, label the work as exploratory and avoid implying confirmatory evidence from post hoc choices.

## 4.6 Interpretation

Interpret results in relation to:
- magnitude and uncertainty;
- biological plausibility;
- study design and limitations;
- alternative explanations;
- external evidence;
- independent validation;
- generalizability.

A small p-value is not an effect size, proof of causality, or evidence that a result is biologically important.
