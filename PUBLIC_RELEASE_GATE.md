# BRQSRF v0.1.1 — Public release gate

**Current status:** private development draft; not yet cleared for public visibility.

A checked item must be supported by an actual verification result. The existence of a script or checklist does not mean a check has passed.

## Required before changing visibility

1. **History and privacy**
   - Create and verify a full mirror backup.
   - Review all branch and tag history for personal email addresses, secrets, credentials, private data, and material not intended for public release.
   - If commit metadata needs cleaning, run scripts/rewrite-history-private-email.ps1 locally. Verify the backup and rewritten history before pushing.
   - Separately inspect GitHub pull-request refs and pages, forks, Actions logs, releases, issues, discussions, and cached views. A branch/tag rewrite does not guarantee their removal.
2. **Repository content**
   - Review every tracked file, including hidden files and scripts.
   - Confirm no credentials, access tokens, private keys, confidential data, or personal data are included.
   - Review third-party text, figures, tables, logos, and datasets for permissions and attribution.
3. **License**
   - Confirm the copyright holder has authority to license each original item under CC BY 4.0.
   - Confirm third-party materials are excluded from the project license where appropriate.
   - The current LICENSE file links to the canonical CC BY 4.0 legal code; GitHub may still report NOASSERTION. Do not claim GitHub has detected or certified the license.
4. **Integrity and metadata**
   - From the exact release checkout, run scripts/generate-manifest.ps1.
   - Run scripts/verify-manifest.ps1 and retain the successful output.
   - Validate CITATION.cff; do not add a DOI until an archive has actually issued one.
   - Check internal links and inspect the final README and release notes.
5. **Release**
   - Freeze and review the exact version, tag, and release notes.
   - Create a GitHub Release only after the release tree is frozen.
   - Enable public visibility only after all preceding checks are complete.

## Scientific status that must remain explicit

BRQSRF v0.1.1 is a proposed, pilot-ready development draft. It is not a consensus-approved, accredited, or empirically validated standard. A public release does not imply completion of a pilot, Delphi process, inter-reviewer agreement study, or independent validation.

## Known blockers at the time this gate was added

- The repository is Private.
- The root MANIFEST.sha256 has not yet been generated for the current main tree.
- Commit history has previously contained a personal email address; branch/tag history cleanup and post-push verification remain required.
- Closed pull request #2 and its associated GitHub references require separate review.
- No versioned GitHub Release or Zenodo DOI has been confirmed.

**Do not change visibility to Public while any required gate remains unchecked.**
