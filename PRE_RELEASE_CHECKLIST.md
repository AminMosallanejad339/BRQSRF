# BRQSRF v0.1.1 — Public release checklist

This checklist distinguishes repository-content checks from actions that require the repository owner's final review. A checked item means it was verified for this release candidate, not merely planned.

## Content and scientific accuracy

- [x] Correct GA4GH VRS stable version to 2.1.0; do not describe ballot builds as stable.
- [x] Update RO-Crate to current long-term release 1.3 and preserve historical 1.1 context.
- [x] Merge new sources into the canonical source registry and annotated bibliography.
- [x] Integrate the five evidence updates into the corresponding core modality modules.
- [x] Clarify STREAMS scope and reflective reporting status.
- [x] Add reference-version maintenance policy.
- [x] Add prospective pilot protocol and evaluation template.
- [x] State that BRQSRF is proposed, not consensus-approved, and not empirically validated.
- [x] Keep S1–S6 source classifications and scope cautions explicit.

## Owner verification before changing repository visibility

- [ ] Review the complete Git history for personal email addresses, credentials, access tokens, confidential data, or other information not intended for public release.
- [ ] If personal commit metadata must be cleaned, run `scripts/rewrite-history-private-email.ps1` locally; verify the backup, old/new address, and local scan before entering `PUSH`.
- [ ] Confirm the current author email shown in Git commits is suitable for public display or configure GitHub's private noreply address for future commits.
- [ ] Review all third-party content, figures, tables, logos, and excerpts for permission, attribution, and license compatibility.
- [ ] Confirm that all original material is authorized for release under CC BY 4.0.
- [ ] Confirm no confidential data, personal data, credentials, or temporary files are present in the complete repository and its history.
- [ ] Run `scripts/generate-manifest.ps1` from the repository root to regenerate `MANIFEST.sha256` for this exact release candidate.
- [ ] Run `scripts/verify-manifest.ps1` and confirm there are no missing, extra, duplicate, or mismatched file entries.
- [ ] Run a local Markdown/link check and validate CITATION.cff (for example, with cffconvert).
- [ ] Complete every item in [PUBLIC_RELEASE_GATE.md](PUBLIC_RELEASE_GATE.md).
- [ ] Review the final tree and proposed changes before integrating them.
- [ ] Change repository visibility from Private to Public in GitHub settings.

## Before a DOI-bearing release

- [ ] Freeze and review the exact release contents.
- [ ] Create a versioned GitHub Release.
- [ ] Confirm Zenodo archived that exact release and issued its version DOI.
- [ ] Add the real DOI to CITATION.cff and README in a subsequent commit.
- [ ] Preserve the concept DOI and instruct users to cite the exact version used.

## Future research milestones, not prerequisites for this development release

A completed pilot, Delphi consensus, inter-reviewer agreement study, multi-project validation, or independent external evaluation is not claimed or implied by this release. These remain future milestones.
