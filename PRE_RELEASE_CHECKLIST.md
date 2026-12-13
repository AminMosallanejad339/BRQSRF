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
- [ ] If personal commit metadata is to be replaced, perform a full local mirror backup and a carefully reviewed history rewrite with a trusted Git history-rewriting tool. Verify all refs locally before any force-push. Do not rely on deleting a script or adding a new commit to remove old metadata.
- [ ] Confirm the current and future author email is the GitHub private noreply address configured in GitHub Settings > Emails.
- [ ] Review all third-party content, figures, tables, logos, and excerpts for permission, attribution, and license compatibility.
- [ ] Confirm that all original material is authorized for release under CC BY 4.0.
- [ ] Confirm no confidential data, personal data, credentials, or temporary files are present in the complete repository and its history.
- [ ] Generate `MANIFEST.sha256` for the exact release candidate using the repository's manifest generator or the validated project manager, commit it to the root of `main`, and verify that the remote file inventory and every checksum match. A local-only manifest does not satisfy this item.
- [ ] Run a local Markdown/link check and validate CITATION.cff (for example, with cffconvert).
- [ ] Review and merge the release-preparation pull request.
- [ ] Re-fetch the repository metadata and confirm its visibility is still Private until the owner deliberately changes it to Public.

## Before a DOI-bearing release

- [ ] Freeze and review the exact release contents.
- [ ] Create a versioned GitHub Release.
- [ ] Confirm Zenodo archived that exact release and issued its version DOI.
- [ ] Add the real DOI to CITATION.cff and README in a subsequent commit.
- [ ] Preserve the concept DOI and instruct users to cite the exact version used.

## Future research milestones, not prerequisites for this development release

A completed pilot, Delphi consensus, inter-reviewer agreement study, multi-project validation, or independent external evaluation is not claimed or implied by this release. These remain future milestones.
