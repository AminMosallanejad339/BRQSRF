# Governance and status

## Project status

BRQSRF is a proposed framework maintained as a versioned research resource. It is not an accredited standard, professional certification, regulatory instrument, or consensus guideline. Version 0.1.1 is a public pilot-ready development draft. It has not undergone formal Delphi consensus, independent external evaluation, or multi-project empirical validation.

## Maintainer and decision-making

For the 0.x development series, the project author and repository maintainer, **Amin Mosallanejad**, is responsible for repository maintenance, release history, acceptance or rejection of changes, methodological rationale, control traceability, and communication of limitations.

Contributions and reviews are welcome, but a review comment or pull request does not become part of BRQSRF until accepted by the maintainer. Decisions should be documented in the relevant issue, pull request, decision log, or changelog.

## Decision criteria

Changes should be assessed against scientific validity and source quality; applicability; clarity and testability; reproducibility and traceability; burden; risk of turning recommendations into false requirements; and compatibility with existing control identifiers and templates.

## Versioning

The project uses a pre-1.0, SemVer-inspired policy:
- **0.MINOR.PATCH**: MINOR may add or materially revise framework content; PATCH is for backward-compatible corrections, clarifications, and editorial fixes.
- **1.0.0**: reserved for a future stable release after documented pilot evaluation, independent review, and a published account of remaining limitations.
- Breaking changes to control identifiers, template fields, or core classifications must be documented with migration guidance where needed.

A version tag must identify an immutable release snapshot. DOI archiving should occur only after release contents are frozen and reviewed.

## Conflicts of interest

Contributors and reviewers should disclose relevant financial, professional, institutional, or personal interests that could reasonably be perceived to influence a proposed change. Material disclosures and their handling should be recorded. A contributor with a relevant conflict should not be the sole reviewer or decision-maker for the affected change.

## Evidence review

Major changes to a control require review of its primary source, current version, scope, and status. Where evidence is uncertain or conflicting, the repository should say so explicitly. S5 requires an identifiable source supporting the specific recommendation; unsupported framework proposals remain S6.

## Control identifiers

Existing identifiers should not be silently reassigned. Retired controls should remain traceable in the changelog or a migration note.

## Pilot data and privacy

Public issues, pull requests, and repository files must not contain direct identifiers, confidential participant-level information, credentials, access tokens, or restricted datasets. Pilot reports should use approved de-identified or aggregated information. Project-specific raw records belong in access-controlled storage, not this public framework repository.

## Future governance

A mature release should establish a multidisciplinary advisory group spanning bioinformatics, biostatistics, experimental biology, data stewardship, research ethics, and scientific publishing. Formal consensus procedures should be considered only after transparent scope and evidence review.
