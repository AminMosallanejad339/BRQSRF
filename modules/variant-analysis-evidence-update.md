# Evidence update: Genomics and variant analysis

> **Development status:** This supplementary note extends the existing
> variant-analysis module. It is not a variant-calling pipeline,
> clinical interpretation framework, or assay validation standard.

## 1. Variant representation and interoperability

Consider the GA4GH Variation Representation Specification (VRS)
when genetic variants must be represented or exchanged in a
consistent, computationally interpretable form.

Reference:
GA4GH Variation Representation Specification, version 2.1.1.
https://vrs.ga4gh.org/en/2.1.1/

VRS supports structured representation of genetic variation.
It does not replace variant calling, normalization, annotation,
filtering, clinical classification, or experimental validation.

When implementing VRS, record:

- specification version;
- software implementation and version;
- model classes used;
- maturity status of relevant classes;
- reference sequence identifiers;
- normalization and representation assumptions;
- conversion or mapping procedures;
- known limitations and unsupported variant types.

Do not assume that every model class or feature has the same
maturity status.

## 2. Variant classes and assay scope

Define the variant classes covered by the study, such as:

- single-nucleotide variants;
- insertions and deletions;
- structural variants;
- copy-number variants;
- repeat expansions;
- mitochondrial variants;
- other assay-specific variation classes.

The workflow and validation plan must be appropriate for the
targeted variant class and assay.

A workflow validated for SNVs and short indels should not
automatically be considered validated for structural variants
or copy-number variants.

## 3. Benchmarking and validation

Document the benchmark dataset and its intended scope.

Record:

- benchmark source and release;
- sample and variant-class coverage;
- reference assembly;
- truth-set limitations;
- callable regions;
- evaluation software and version;
- matching and comparison criteria;
- precision and recall or other appropriate metrics;
- limitations affecting interpretation.

Benchmark results should be interpreted in the context of the
assay, variant class, sequencing technology, and truth-set
characteristics.

Do not use one benchmark result as evidence of universal performance
across all variant classes or sample types.

## 4. Representation versus interpretation

Keep the following tasks separate:

1. detection of a variant;
2. normalization and representation;
3. annotation;
4. prioritization;
5. biological or clinical interpretation;
6. orthogonal or experimental validation.

A standardized representation does not establish pathogenicity,
functional impact, or clinical validity.

## 5. Reporting

The final report should identify the reference assembly, annotation
resources, software versions, variant representation approach,
filtering criteria, benchmark resources, validation evidence, and
limitations.

For clinical use, additional clinical laboratory, regulatory,
accreditation, and reporting requirements may apply. BRQSRF does
not replace those requirements.
