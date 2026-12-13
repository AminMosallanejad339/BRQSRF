# Evidence update: Proteomics and metabolomics

> **Development status:** This supplementary note expands reporting
> considerations for proteomics and metabolomics. It is not a
> validated analytical protocol.

## 1. Keep the analytical domains distinct

Proteomics and metabolomics share some experimental and computational
quality concerns, but their measurement technologies, identification
procedures, confidence criteria, and reporting requirements differ.

A project should identify the analytical domain and platform before
selecting reporting resources.

At minimum, distinguish:

- mass-spectrometry-based proteomics;
- affinity-based proteomics;
- LC-MS-based metabolomics;
- GC-MS-based metabolomics;
- NMR-based metabolomics;
- targeted and untargeted acquisition strategies.

Do not assume that one reporting checklist covers all these
approaches.

## 2. Metabolomics reporting

For mass-spectrometry-based metabolomics, consult:

Alseekh S, Aharoni A, Brotman Y, et al. (2021).
*Mass spectrometry-based metabolomics: a guide for annotation,
quantification and best reporting practices.*
https://doi.org/10.1038/s41592-021-01197-1

Where applicable, document:

- sample collection and storage;
- sample preparation and extraction;
- biological and technical replication;
- randomization and batch allocation;
- chromatography conditions;
- column properties and mobile phase;
- ionization source and acquisition mode;
- MS and MS/MS acquisition settings;
- internal standards and pooled quality-control samples;
- feature detection and alignment;
- annotation and identification evidence;
- quantification and normalization;
- missing-data handling;
- quality-control and drift assessment.

Distinguish a detected feature, a putative annotation, and a
confidently identified metabolite. Report the evidence supporting
the identification.

## 3. Proteomics reporting

Proteomics-specific reporting resources should be selected according
to the acquisition and analysis strategy.

The project should identify whether it uses:

- data-dependent acquisition;
- data-independent acquisition;
- targeted mass spectrometry;
- label-free quantification;
- isotope-labelled quantification;
- affinity-based measurement.

Record the applicable reporting resource, repository requirements,
search-space definition, protein sequence database and release,
search parameters, identification criteria, quantification method,
and quality-control strategy.

This supplementary file does not designate a single proteomics
reporting standard as universally applicable. Verify the relevant
primary proteomics reporting specification before entering it as
a project requirement.

## 4. Identification and quantification

For both domains, distinguish measurement from biological
interpretation.

The report should state:

- how features or analytes were detected;
- how identities were assigned;
- which confidence criteria were applied;
- how ambiguous identifications were handled;
- how quantification was performed;
- how missing values were treated;
- how batch effects and technical variation were assessed.

Do not present putative metabolite annotations as confirmed chemical
identities without supporting evidence.

## 5. Statistical analysis

Document:

- the biological unit;
- technical replication;
- randomization and batch structure;
- normalization and transformation;
- missingness assumptions;
- multiple-testing correction;
- sensitivity analyses;
- uncertainty in identification and quantification.

Thresholds for mass accuracy, retention time, identification
confidence, or pooled-QC variability must be justified for the
platform and study. Do not treat them as universal BRQSRF thresholds.

## 6. Reporting and data availability

Where permitted, provide access to raw and processed data, analysis
parameters, software versions, reference databases, and metadata.

Repository selection and submission requirements should be checked
for the exact data type and study design.

## 7. Limitations

The metabolomics reference listed above is specific to
mass-spectrometry-based metabolomics. Do not generalize it without
justification to NMR or other measurement technologies.

Proteomics-specific standards and repository requirements remain
assay-dependent and should be added to the source registry only after
their primary documentation and current versions are verified.
