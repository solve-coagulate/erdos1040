# Erdős capacity-one workbench

This repository is a working library for the capacity-one Erdős-Herzog-Piranian lemniscate problem.

## Release status

This repository is a **conditional research artifact**. It contains:

- an internally audited human proof candidate for the arbitrary compact
  capacity-one assertion, conditional on PT1--PT3 and ENT;
- a compiled Lean theorem verifying the local deduction from those four
  explicit interfaces; and
- source audits and Lean-facing contracts for the classical mathematics that
  remains to be formally proved or imported.

It does **not** claim an unconditional theorem, independent peer review,
complete formal verification of the four external interfaces, or publication
priority. The authoritative qualification is in
[`index/current-status.md`](index/current-status.md), and the exact remaining
assumptions are in
[`dependency-proofs/assumption-register.md`](dependency-proofs/assumption-register.md).

Release preparation and reproducibility instructions are in
[`RELEASE.md`](RELEASE.md). Draft `v0.1.0` release notes and the latest dated
verification record are in [`RELEASE_NOTES.md`](RELEASE_NOTES.md) and
[`RELEASE_VERIFICATION.md`](RELEASE_VERIFICATION.md).

## Start here

1. Read [`AGENTS.md`](AGENTS.md) for the workspace rules and handoff
   protocol.
2. Read [`index/current-status.md`](index/current-status.md). It states the
   current mathematical result, its verification boundary, and the one active
   next task.
3. Follow the links from [`index/research-agenda.md`](index/research-agenda.md)
   for a mathematical investigation, or [`formalization/README.md`](formalization/README.md)
   for Lean work.
4. Before relying on the main result, read its
   [`human-proof audit`](index/human-proof-audit.md) and the detailed
   [`external-circle proof`](atoms/external-circle-capacity-one-theorem.md).

The atomized library is the working source of truth. `raw/` is provenance
only; consult [`index/raw-retirement-audit.md`](index/raw-retirement-audit.md)
before opening it.

## Layout

- `atoms/`: one theorem, lemma, definition, claim, or counterexample per file.
- `strategies/`: working approaches and proof plans.
- `failed-approaches/`: dead ends and why they failed.
- `open-questions/`: one unresolved question per file.
- `investigations/`: chronological reasoning trails for new research attempts.
- `index/`: navigation pages and project maps.
- `index/source-bibliography.md`: provenance names for the original notes.
- `paper/`: theorem-first and formalization LaTeX manuscripts, PDFs, and shared bibliography.
- `dependency-proofs/`: source audits, formal contracts, and proof workspaces
  for PT1--PT3 and ENT.
- `scripts/extract-pdf-text.py`: helper for PDF text extraction.
- `formalization/`: repository-local Lean/mathlib project and formalization
  plan.

The next formalization phase is bottom-up. External citations are provenance,
not proof atoms: decompose each A1--A15 obligation into human-readable local
lemmas, then prove those lemmas in Lean before extending the conditional
theorem. The handoff and recommended dependency grouping are in
[`strategies/bottom-up-dependency-formalization.md`](strategies/bottom-up-dependency-formalization.md).

## Reproduce the checked artifact

After the one-time Lean setup described in
[`formalization/README.md`](formalization/README.md), run:

```sh
./scripts/check-release.sh
```

This builds the normal Lean project, runs the theorem-boundary and staged
dependency audits, executes the Lean smoke test, and rebuilds both papers. It
does not publish, commit, tag, or modify remote state.

## Working rule

Work from the atomized library first. `raw/` is an archive of unstructured
prior-agent work, not an authoritative mathematical source: it may contain
duplicate files, incomplete proofs, and superseded conclusions. Its useful
content has been mapped in `index/raw-retirement-audit.md`; consult it only
for a specific provenance or wording question. Start substantive work from
`index/research-agenda.md`, record it in `investigations/`, and promote only
useful claims, proof paths, and failures into the working library.
