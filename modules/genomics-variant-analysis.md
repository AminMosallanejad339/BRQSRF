# Modality module: Genomics and variant analysis


> **Development status:** This module is a preliminary planning scaffold for the BRQSRF public development draft. It is not a complete or empirically validated protocol. Verify current domain-specific standards, repository requirements, and primary sources before applying it.
## 1. Define the target
Specify germline or somatic, rare or common variants, SNVs/indels/SVs/CNVs, population or individual-level inference, clinical or research-only intent, and intended downstream use.

## 2. Data and reference
Record sample identity and relationships, sequencing platform, library strategy, read layout, reference genome assembly, decoy/alt contigs where applicable, annotation release, and provenance. Preserve raw reads and checksums when permitted.

## 3. Processing and QC
Document read QC, alignment, duplicate handling, recalibration if used, variant calling, filtering, normalization/representation, and annotation. Record tool versions and parameters. Evaluate contamination, coverage, mapping quality, callability, and sample concordance using assay-appropriate metrics.

## 4. Interpretation
Separate variant detection from pathogenicity or functional interpretation. Record population databases, transcript choice, annotation versions, evidence criteria, and uncertainty. Avoid clinical claims unless the work follows applicable clinical validation, accreditation, and reporting requirements.

## 5. Validation and reporting
Describe orthogonal confirmation where warranted, benchmark datasets, sensitivity/precision, limitations of assay coverage, and access restrictions. Do not infer a universal QC threshold across platforms or variant classes.

## Additional evidence and interoperability (v0.1.1)

Where interoperable computational representation or exchange of genetic variants is needed, consider the GA4GH Variation Representation Specification (VRS). The stable release identified for this update is **VRS 2.1.0**; later ballot builds are pre-release and should not be described as stable. Official release documentation: https://vrs.ga4gh.org/en/2.1/releases/index.html

Record the VRS version, software implementation/version, model classes used, maturity status of each relevant class, reference sequence identifiers, representation assumptions and known limitations. VRS does not replace variant calling, normalization, annotation, filtering, clinical interpretation or experimental validation.

The selected workflow and validation strategy must remain specific to the assay and variant class. See REF-016 in the source registry.
