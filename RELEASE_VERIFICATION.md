# Release verification record

## Candidate baseline

- Date: 2026-07-15 (Australia/Perth)
- Baseline commit: `067ad97`
- Intended artifact: proposed `v0.1.0` conditional research release
- Final-release status: not yet eligible

The baseline commit contains the compiled conditional theorem, dependency
staging packages, manuscripts, and release scripts. Two third-party PDFs were
deliberately left untracked pending the redistribution audit.

## Checks completed

| Check | Result | Qualification |
| --- | --- | --- |
| `./scripts/build-lean-formalization.sh` | passed | Non-fatal linter and deprecation warnings remain. |
| `./scripts/smoke-test-lean-formalization.sh` | passed | The valid fixture compiled and the deliberately broken fixture was rejected. |
| Public `CapacityOneAudit.lean` theorem audit | passed | The conditional theorem reports only `propext`, `Classical.choice`, and `Quot.sound`. |
| `./scripts/audit-lean-dependencies.sh` | passed | This checks local source contracts and adapters; it does not prove PT1--PT3 or ENT. |
| `./scripts/build-papers.sh` | passed | Both PDFs were rebuilt with Tectonic's bundled FreeMono. Remaining diagnostics are non-fatal underfull-box warnings in `main.tex`. |
| Shell syntax and `git diff --check` | passed | Release scripts parsed successfully and no whitespace errors were reported. |

## Final gate still open

`./scripts/check-release.sh --final` is expected to fail until all of the
following are resolved:

- a repository license;
- preferred citation and public commit identity;
- a fixed release date;
- completed third-party redistribution decisions;
- confirmation of the proposed `v0.1.0` version; and
- a clean worktree at the exact commit to be tagged.

When final mode succeeds, it prints the verified clean `HEAD`. Preserve that
output with the GitHub/archival release record so the executed verification is
tied to the tag target without attempting a self-referential commit hash
inside the commit itself.
