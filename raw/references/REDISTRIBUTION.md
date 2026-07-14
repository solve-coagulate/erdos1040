# Third-party source redistribution audit

Status: `needs-review`

This page is a release gate, not a mathematical-source audit. The repository
may cite and locally inspect a source without having permission to redistribute
the downloaded file. Before a public tag, replace every `needs-review` decision
with either:

- `include`: the exact license or permission permitting redistribution is
  recorded; or
- `exclude`: the local file is removed from the public tree while its citation,
  checksum, and provenance record are retained.

| Local file | Git state at audit | Redistribution evidence | Decision |
| --- | --- | --- | --- |
| `krishnapur-lundberg-ramachandran-2025.pdf` | tracked | not yet recorded | `needs-review` |
| `krishnapur-lundberg-ramachandran-2025-source.tar.gz` | tracked | not yet recorded | `needs-review` |
| `pritsker-2005-small-polynomials.pdf` | tracked | not yet recorded | `needs-review` |
| `saff-2010-logarithmic-potential-theory.pdf` | tracked | not yet recorded | `needs-review` |
| `nazarov-polterovich-sodin-2005.pdf` | untracked | not yet recorded | `needs-review` |
| `baribeau-ransford-2018-analytic-multifunctions.pdf` | untracked | not yet recorded | `needs-review` |

Do not infer a license from the presence of an arXiv or DOI link. Record the
license attached to the exact downloaded version or obtain permission from the
rights holder.
