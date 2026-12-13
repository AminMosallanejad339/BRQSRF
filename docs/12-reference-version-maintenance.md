# 12. Reference versioning and maintenance

## 12.1 Purpose

This document defines how BRQSRF maintains its external reference
resources, including standards, technical specifications, reporting
guidelines, methodological reviews, and discovery registries.

The purpose is to improve traceability and prevent outdated,
misclassified, or out-of-scope resources from being presented as
current requirements.

This policy is a BRQSRF governance proposal. It is not an external
standard.

## 12.2 Resource identity

Each resource entered into the source registry should have:

- a unique source identifier;
- a full title;
- named authors or issuing organization;
- publication year or version;
- DOI or official URL;
- resource type;
- status and scope note;
- intended BRQSRF use.

Where a resource has multiple versions, record the exact version
consulted by the project.

## 12.3 Resource types

The registry should distinguish at least:

1. legal, ethical, contractual, or regulatory requirements;
2. repository and database requirements;
3. journal and publisher requirements;
4. formal standards and technical specifications;
5. proposed standards and consensus guidance;
6. reporting guidelines;
7. methodological reviews and research recommendations;
8. discovery registries and information portals.

A discovery registry is not itself a universal standard.

A methodological review is not automatically a reporting guideline.

A consensus statement should not be described as a formal technical
standard unless the issuing body explicitly establishes that status.

## 12.4 Version checks

When reviewing a resource:

1. locate the official issuing organization or publisher page;
2. identify the current version or version of record;
3. check for corrections, expressions of concern, retractions,
   and superseding documents;
4. verify the resource's scope and intended users;
5. record the date on which the version was checked;
6. preserve older version references when they explain historical
   project decisions.

Do not silently replace a version that was actually used in a
completed project.

## 12.5 Example: RO-Crate

The BRQSRF canonical source registry and bibliography now identify RO-Crate 1.3 as the current long-term release. Version 1.1 is retained only as a historical reference for projects that used that version.

For new projects, consult the current official specification:

https://www.researchobject.org/ro-crate/specification

The version-specific RO-Crate 1.3 record is available at:

https://doi.org/10.5281/zenodo.20720080

For historical projects, retain the exact version that was used.
Do not rewrite historical provenance to imply that an older project
used a later specification.

RO-Crate is a research object packaging specification. Its adoption
does not by itself guarantee computational reproducibility,
complete provenance, or scientific validity.

## 12.6 Evidence classification

The BRQSRF S1–S6 source classification should be applied to each
individual control or requirement, not merely to an entire document.

- S1: legal, ethical, contractual, or regulatory requirement.
- S2: repository or database requirement.
- S3: journal or publisher requirement.
- S4: published standard or proposed standard, with its exact
  maturity and status stated.
- S5: scientifically supported recommendation with a relevant
  source for the specific recommendation.
- S6: proposal introduced by BRQSRF itself.

A citation alone does not establish that a control is S1–S5.
The source must support the specific requirement and its scope.

Do not describe S6 controls as externally mandated or as established
scientific consensus.

## 12.7 Change management

When adding or changing a reference:

- preserve existing source identifiers;
- assign new identifiers sequentially;
- do not reuse retired identifiers;
- update the annotated bibliography;
- explain the reason for the addition or change;
- identify affected modules;
- record any known applicability limitation.

When an existing resource is superseded, retain its historical
record where it supports reproducibility or explains earlier
project decisions.

## 12.8 Review frequency

As a proposed maintenance practice, review high-impact resources:

- before a new BRQSRF release;
- when a repository or journal requirement changes;
- when a cited specification announces a new release;
- when a correction, expression of concern, or retraction is issued;
- when a project applies a resource to a materially different assay
  or study context.

The review interval should be proportionate to the rate of change
and consequence of using an outdated resource.

## 12.9 Limitations

The BRQSRF source registry is a curated starting point, not an
exhaustive systematic review.

The presence of a resource in the registry does not mean:

- that it applies to every project;
- that every recommendation is mandatory;
- that the resource has been independently validated by BRQSRF;
- that all requirements in the resource have been implemented;
- that the BRQSRF framework has achieved consensus approval.

Project teams remain responsible for checking the authoritative
requirements applicable to their own work.
