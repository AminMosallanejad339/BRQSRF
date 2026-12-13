# Evidence update: Metagenomics and microbiome sequencing

> **Development status:** This is a supplementary evidence note for the
> BRQSRF metagenomics module. It is not a validated protocol, universal
> checklist, or replacement for the existing module.

## 1. Reporting guidance

For environmental and host-associated microbiome studies, consider
the STREAMS guidelines.

Kelliher JM, Mirzayi C, Bordenstein SR, et al. (2025).
https://doi.org/10.1038/s41564-025-02186-2

STREAMS contains 67 reporting items and is intended to improve
technical reporting and review of microbiome studies within its
stated scope.

The project should record:

- whether STREAMS is applicable to the study;
- which checklist version was consulted;
- which applicable items were addressed;
- where relevant information appears in project documentation;
- any omitted item and the reason for omission.

Do not assume that STREAMS applies automatically to every microbiome
study or every sequencing assay.

## 2. Low-biomass contamination

For low-biomass microbiome studies, consult:

Fierer N, Leung PM, Lappan R, et al. (2025).
https://doi.org/10.1038/s41564-025-02035-2

Low-biomass samples can be disproportionately affected by reagent
contamination, environmental contamination, and cross-contamination.
The contamination background may be comparable to or greater than
the biological signal.

Where relevant, document:

- sample collection and handling procedures;
- extraction and library preparation batches;
- negative extraction controls;
- library blanks and other relevant negative controls;
- positive controls or mock communities where appropriate;
- reagent and laboratory batch information;
- contamination assessment method;
- criteria used to identify potential contaminants;
- removal or retention decisions;
- sensitivity of results to contamination handling.

The number and type of controls should be justified by the study
design, sample type, and expected biomass.

## 3. Analytical transparency

For each metagenomic workflow, record:

- marker-gene or shotgun strategy;
- sequencing platform and library strategy;
- read-processing and filtering steps;
- host-read removal, if applicable;
- denoising, assembly, or taxonomic profiling method;
- reference database and exact release;
- functional annotation resources and versions;
- software versions and parameters;
- sample-level quality metrics;
- relevant negative-control results.

Database choice and release can materially affect taxonomic and
functional profiles. Preserve exact database identifiers and
release information.

## 4. Statistical interpretation

The analysis plan should address:

- biological and technical units;
- repeated measures and paired sampling;
- compositionality and sparsity;
- confounding and batch effects;
- sequencing depth and sample coverage;
- multiple testing;
- uncertainty in taxonomic and functional assignment.

Relative abundance should not be interpreted as absolute microbial
abundance unless supported by appropriate measurements or a
justified model.

## 5. Reporting

The final report should make it possible to trace each reported result
to its sample, controls, processing workflow, reference database,
statistical model, and relevant analysis decision.

A study-specific checklist may combine applicable STREAMS items
with low-biomass contamination guidance. This combination is a
BRQSRF implementation suggestion, not a separately validated or
formally endorsed standard.

## 6. Limitations

Neither STREAMS nor the low-biomass guidance provides one universally
appropriate pipeline, contamination threshold, or statistical method
for all microbiome studies.

Applicability must be evaluated against the study context.
