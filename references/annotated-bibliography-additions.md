# Annotated bibliography additions

This file supplements `annotated-bibliography.md`. It does not replace
the existing bibliography or imply that every listed resource is
mandatory for every bioinformatics project.

Before adopting a resource as a project requirement, verify its current
version, issuing body, scope, and applicability to the specific assay,
organism, study design, and intended use.

## Microbiome and metagenomics

### STREAMS guidelines

Kelliher JM, Mirzayi C, Bordenstein SR, et al.
*STREAMS guidelines: standards for technical reporting in environmental
and host-associated microbiome studies.*
Nature Microbiology. 2025;10:3059–3068.
https://doi.org/10.1038/s41564-025-02186-2

**Status and scope:** Consensus Statement published in 2025. The
guidelines contain 67 reporting items and address environmental,
synthetic, and host-associated microbiome studies, with scope defined
by the original guideline.

**BRQSRF use:** Consider STREAMS when planning and reporting studies
within its stated scope. Do not assume that every item applies to
every human microbiome study or sequencing assay. Consult the original
checklist and record the version used.

### Low-biomass microbiome contamination guidance

Fierer N, Leung PM, Lappan R, et al.
*Guidelines for preventing and reporting contamination in low-biomass
microbiome studies.*
Nature Microbiology. 2025;10:1570–1580.
https://doi.org/10.1038/s41564-025-02035-2

**Status and scope:** Consensus Statement published in 2025. It
addresses contamination and cross-contamination risks in low-biomass
environments and provides recommendations for study design, sample
handling, analysis, and reporting.

**BRQSRF use:** Apply when the biological material or environment has
low microbial biomass or when the expected microbial signal approaches
the contamination background. Do not convert its recommendations into
one universal contamination-removal algorithm or threshold.

## Single-cell analysis

### Best practices for single-cell analysis across modalities

Heumos L, Schaar AC, Lance C, et al.
*Best practices for single-cell analysis across modalities.*
Nature Reviews Genetics. 2023;24:550–572.
https://doi.org/10.1038/s41576-023-00586-w

**Status and scope:** Peer-reviewed methodological review covering
single-cell analysis across modalities. It is not a formal universal
standard and should not be treated as a fixed pipeline.

**BRQSRF use:** Use as a methodological reference when reviewing
preprocessing, quality control, integration, annotation, and downstream
analysis choices. Select methods according to assay, tissue, study
design, and research question.

## Metabolomics

### Mass spectrometry-based metabolomics reporting

Alseekh S, Aharoni A, Brotman Y, et al.
*Mass spectrometry-based metabolomics: a guide for annotation,
quantification and best reporting practices.*
Nature Methods. 2021;18:747–756.
https://doi.org/10.1038/s41592-021-01197-1

**Status and scope:** Methodological perspective and reporting guidance
for mass-spectrometry-based metabolomics, including sample preparation,
replication, randomization, quantification, annotation, and reporting.

**BRQSRF use:** Use when designing or reporting LC-MS- or GC-MS-based
metabolomics studies. Record acquisition conditions, annotation
evidence, quantification procedures, and uncertainty. Do not
automatically generalize these recommendations to all metabolomics
platforms.

## Variant representation

### GA4GH Variation Representation Specification

Global Alliance for Genomics and Health (GA4GH).
*Variation Representation Specification (VRS), version 2.1.1.*
Official specification:
https://vrs.ga4gh.org/en/2.1.1/

**Status and scope:** GA4GH technical specification for computational
representation and exchange of genetic variation. The specification
contains model classes with different maturity levels; check the
maturity of the particular class or feature being implemented.

**BRQSRF use:** Consider VRS when interoperable representation or
exchange of variants is required. VRS does not replace variant
calling, normalization, annotation, clinical interpretation, or
experimental validation.

## Multi-omics integration

### Technical review of multi-omics integration methods

Baião AR, Cai Z, Poulos RC, Robinson PJ, Reddel RR, Zhong Q, Vinga S,
Gonçalves E.
*A technical review of multi-omics data integration methods: from
classical statistical to deep generative approaches.*
Briefings in Bioinformatics. 2025;26(4):bbaf355.
https://doi.org/10.1093/bib/bbaf355

**Status and scope:** Peer-reviewed methodological review of statistical
and machine-learning approaches to multi-omics integration, including
deep generative methods. It is not a universal benchmark or a
prescriptive analysis pipeline.

**BRQSRF use:** Use to inform the selection and documentation of
integration strategies. Explicitly describe data heterogeneity,
missingness, batch effects, model assumptions, validation, and
sensitivity to analytical choices.

## Research object packaging

### RO-Crate Specification

RO-Crate community.
*RO-Crate Specification, version 1.3.*
Official specification:
https://www.researchobject.org/ro-crate/specification

Version-specific DOI:
https://doi.org/10.5281/zenodo.20720080

**Status and scope:** Community specification for packaging research
data and associated metadata. The official specification website
identifies version 1.3 as the current long-term release.

**BRQSRF use:** Consider RO-Crate when a portable research object and
machine-readable contextual metadata are useful. Its use does not by
itself guarantee complete provenance, computational re-executability,
or scientific reproducibility.

## Citation and source-selection cautions

1. A consensus statement, technical specification, methodological
   review, and reporting guideline are different resource types.
2. A resource may apply only to a particular assay, sample type,
   organism, or analytical purpose.
3. Do not convert a domain-specific recommendation into a universal
   BRQSRF threshold without explicit justification.
4. Record the exact resource version used in each project.
5. Where a specification defines maturity levels for individual
   components, record the maturity of the component actually used.
6. This bibliography is a curated supplement, not an exhaustive
   systematic review.
