# Release guide

## Intended release

The current artifact is suitable for release only under the description:

> Lean-verified conditional reduction for the arbitrary compact
> capacity-one Erdős--Herzog--Piranian assertion, relative to four explicit
> external interfaces (PT1, PT2, PT3, and ENT).

The release may present the proof strategy, local Lean verification,
dependency analysis, manuscripts, and source-audit work. It must not describe
the arbitrary compact theorem as unconditional, independently peer reviewed,
fully formalized, or publication-priority establishing.

The proposed tag is `v0.1.0`, matching `formalization/lakefile.toml`. Its
draft notes are in [`RELEASE_NOTES.md`](RELEASE_NOTES.md), and the latest
candidate check is recorded in
[`RELEASE_VERIFICATION.md`](RELEASE_VERIFICATION.md).

## Reproducibility

On a fresh checkout, install the repository-local Lean toolchain once:

```sh
./scripts/setup-lean-formalization.sh
```

The paper build also requires
[Tectonic](https://tectonic-typesetting.github.io/). Its downloaded bundle and
format cache are kept under the ignored repository `.cache/` directory. The
first paper build needs outbound access to fetch that bundle; later builds can
reuse the local cache.

Then run the complete candidate check (the final metadata and clean-worktree
gate is enabled separately with `--final`):

```sh
./scripts/check-release.sh
```

The check performs the following operations in the foreground:

1. the normal Lean build;
2. the Lean smoke test;
3. the public theorem-boundary audit;
4. the staged PT1--PT3/ENT dependency audit;
5. both Tectonic paper builds; and
6. Git whitespace checks plus candidate metadata warnings. Final metadata
   validation and clean-worktree enforcement are performed by
   `./scripts/check-release.sh --final`.

The staged dependency audit validates local contracts, adapters, and proof
terms. It does not construct the four external interface values or prove the
classical source mathematics.

## Required decisions before a public tag

These are maintainer decisions and are deliberately not inferred by an
automated release-preparation pass:

- choose and add a `LICENSE` file;
- settle the human authorship and preferred-citation wording, then add
  `CITATION.cff`;
- confirm the public Git author/committer name and email, replacing any
  machine-generated local-host identity before pushing;
- confirm the proposed `v0.1.0` release version/tag and archival title, or
  update the Lean manifest and release notes together;
- confirm the public repository URL and any DOI/archive metadata; and
- decide whether the PDFs or only their LaTeX sources are release assets.
- resolve every `needs-review` entry in
  [`raw/references/REDISTRIBUTION.md`](raw/references/REDISTRIBUTION.md), either
  by recording verified redistribution permission or by excluding the local
  source copy from the public tree.

Run `./scripts/check-release.sh --final` after those decisions. Final mode
also requires a clean Git worktree.

## Mathematical and formalization boundary

Before tagging, compare these files and ensure they state the same status:

- [`README.md`](README.md);
- [`RELEASE_NOTES.md`](RELEASE_NOTES.md);
- [`RELEASE_VERIFICATION.md`](RELEASE_VERIFICATION.md);
- [`index/current-status.md`](index/current-status.md);
- [`index/human-proof-audit.md`](index/human-proof-audit.md);
- [`index/lean-formalization-map.md`](index/lean-formalization-map.md);
- [`dependency-proofs/assumption-register.md`](dependency-proofs/assumption-register.md);
- [`paper/main.tex`](paper/main.tex); and
- [`paper/formalization.tex`](paper/formalization.tex).

PT1--PT3 and ENT must remain explicit external inputs until each source
package is proved locally or imported from a verified formal development with
the provenance and axiom audit required by
[`dependency-proofs/source-import-packets.md`](dependency-proofs/source-import-packets.md).

## Tagging checklist

- [ ] `LICENSE` and `CITATION.cff` reflect maintainer decisions.
- [ ] The public Git author and committer identity is intentional.
- [ ] Version, date, repository URL, and archive metadata agree everywhere.
- [ ] Release-note and verification placeholders have been replaced with the
      final date and eligibility status.
- [ ] Archived third-party PDFs and source bundles have an explicit
      redistribution decision.
- [ ] `./scripts/check-release.sh --final` exits successfully.
- [ ] The human proof and external-interface statements have the intended
      independent review status.
- [ ] The release notes prominently say "conditional on PT1--PT3 and ENT."
- [ ] No tag, GitHub release, or archival deposit is created from an
      uncommitted worktree.
