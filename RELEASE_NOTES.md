# v0.1.0 conditional research artifact

Status: release candidate; public date pending.

The proposed `v0.1.0` tag matches the version currently declared in
`formalization/lakefile.toml`. Confirm that version before tagging, or update
both the manifest and these notes together.

## Accurate release description

> Lean-verified conditional reduction for the arbitrary compact
> capacity-one Erdős--Herzog--Piranian assertion, relative to four explicit
> external interfaces (PT1, PT2, PT3, and ENT).

This release does not claim an unconditional theorem, independent peer
review, complete formal verification of the four external interfaces, or
publication priority.

## Highlights

- Complete human proof candidate for the arbitrary compact capacity-one
  assertion, internally audited relative to PT1--PT3 and ENT.
- Compiled Lean theorem
  `capacityOne_conditional_four_interfaces_draft`, verifying the complete
  local deduction from the four explicit interface structures.
- Formalized finite root counting, polynomial logarithms, planar logarithmic
  kernel `L1` theory, Banach-valued strong-law empirical roots, area transfer,
  exterior-circle approximation, separator construction, and infimum stage.
- Source-normalized PT1--PT3/ENT dependency packages with separate source
  contracts, local adapters, and an explicit A1--A15 assumption ledger.
- Theorem-first and formalization-companion manuscripts, reproducibly built
  with Tectonic.
- A single release-candidate check covering the normal Lean graph, smoke
  tests, public theorem audit, staged dependency audit, and both papers;
  final mode adds the metadata and clean-worktree gate.

## Verification boundary

The local Lean proof terms and dependency adapters use only the expected
foundational dependencies `propext`, `Classical.choice`, and `Quot.sound`.
PT1--PT3 and ENT remain quantified mathematical inputs; their classical
source mathematics is not proved or formally imported by this release.

The dated candidate check is recorded in
[`RELEASE_VERIFICATION.md`](RELEASE_VERIFICATION.md). The exact unresolved
source obligations are recorded in
[`dependency-proofs/assumption-register.md`](dependency-proofs/assumption-register.md).

## Known limitations and pre-tag decisions

- PT1--PT3 and ENT require independent source validation and eventual formal
  proof or verified import.
- The human proof has not received independent peer review.
- `LICENSE`, `CITATION.cff`, authorship wording, and the fixed release date
  remain maintainer decisions.
- Third-party source files remain subject to the decisions in
  [`raw/references/REDISTRIBUTION.md`](raw/references/REDISTRIBUTION.md).
- The two local third-party PDFs currently left untracked must not be included
  accidentally in a public release.

The complete release procedure is in [`RELEASE.md`](RELEASE.md).
