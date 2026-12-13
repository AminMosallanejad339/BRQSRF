# BRQSRF v0.1.0 — Pre-release checklist

This checklist distinguishes release blockers from later research milestones. A checked item means it has been verified for the exact release candidate, not merely planned.

## Required before public GitHub upload

- [ ] Confirm author identity and authority to license all original material in the repository.
- [x] State the project status as a public development draft and disclose lack of Delphi consensus, independent evaluation, and empirical validation.
- [x] Avoid placeholder or fabricated DOI values.
- [ ] Review all third-party content, figures, tables, logos, and excerpts for permission, attribution, and license compatibility.
- [ ] Verify all external references and the exact source supporting every S5 recommendation.
- [x] Distinguish S4 formal standards from proposals, community specifications, repository checklists, and guidance.
- [x] Keep unsupported framework proposals classified as S6.
- [x] Mark modality modules as preliminary planning scaffolds, not validated protocols.
- [x] Add a template usage guide and synthetic example rows to template CSV files.
- [x] Add a minimal `.gitignore`.
- [ ] Run a final local link and Markdown check after the GitHub repository URL is known.
- [ ] Confirm no confidential data, personal data, credentials, or temporary files are included.
- [ ] Verify the final repository root contains `README.md`, `CITATION.cff`, `LICENSE`, `docs/`, `modules/`, `templates/`, and `references/`.

## Recommended before or shortly after upload

- [ ] Ask at least one bioinformatics/biostatistics colleague for an editorial and technical review.
- [ ] Open a public issue for community feedback and track unresolved questions.
- [ ] Add a pilot project only after defining a transparent evaluation protocol; do not imply validation before results exist.

## Required before a DOI-bearing release

- [ ] Freeze and review the exact release contents.
- [ ] Create a versioned GitHub Release.
- [ ] Confirm Zenodo archived that exact release and issued its version DOI.
- [ ] Add the real DOI to `CITATION.cff` and README in a subsequent commit.
- [ ] Preserve the concept DOI and instruct users to cite the exact version used.

## Not a prerequisite for v0.1.0

A completed pilot, Delphi consensus, inter-reviewer agreement study, multi-project validation, or independent external evaluation is not required to publish a clearly labelled public development draft. These remain explicit future milestones.
