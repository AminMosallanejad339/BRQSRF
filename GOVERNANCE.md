# Governance and status

## Project status

BRQSRF is a proposed framework maintained as a versioned research resource. It is not an accredited standard, professional certification, regulatory instrument, or consensus guideline. Version 0.1.0 is a public development draft and has not undergone formal Delphi consensus, independent external evaluation, or multi-project empirical validation.

## Maintainer and decision-making

For the 0.x development series, the project author and repository maintainer, **Amin Mosallanejad**, is responsible for:
- maintaining the repository and release history;
- deciding whether proposed changes are accepted, deferred, or rejected;
- ensuring that substantive methodological changes have a documented rationale;
- preserving traceability of control identifiers and changes;
- correcting errors and communicating material limitations.

Contributions and reviews are welcome, but a review comment or pull request does not become part of BRQSRF until accepted by the maintainer. The maintainer's decisions should be documented in the relevant issue, pull request, decision log, or changelog.

## Decision criteria

Changes should be assessed against:
- scientific validity and source quality;
- applicability across data modalities;
- clarity and testability;
- reproducibility and traceability;
- burden imposed on researchers;
- risk of converting a recommendation into a false requirement;
- compatibility with existing control identifiers and templates.

## Versioning

The project uses a pre-1.0, SemVer-inspired versioning policy:
- **0.MINOR.PATCH**: during public development, MINOR may add or materially revise framework content; PATCH is for backward-compatible corrections, clarifications, and editorial fixes.
- **1.0.0**: reserved for a future stable release after documented pilot evaluation, independent review, and a published account of remaining limitations.
- Breaking changes to control identifiers, template fields, or core classifications must be documented in `CHANGELOG.md` with migration guidance where needed.

A version tag must identify an immutable release snapshot. DOI archiving should occur only after the release contents have been frozen and reviewed.

## Conflicts of interest

Contributors and reviewers should disclose relevant financial, professional, institutional, or personal interests that could reasonably be perceived to influence a proposed change. The maintainer should record material disclosures and explain how they were handled. A contributor with a relevant conflict should not be the sole reviewer or decision-maker for the affected change.

## Evidence review

Major changes to a control require review of its primary source, current version, scope, and status. Where evidence is uncertain or conflicting, the repository should say so explicitly. S5 requires an identifiable source that supports the specific recommendation; unsupported framework proposals remain S6.

## Control identifiers

Existing identifiers should not be silently reassigned. Retired controls should remain traceable in the changelog or a migration note.

## Future governance

A mature release should establish a multidisciplinary advisory group spanning bioinformatics, biostatistics, experimental biology, data stewardship, research ethics, and scientific publishing. Formal consensus procedures should be considered only after a transparent scope and evidence review have been published.
