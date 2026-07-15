---
id: "A3-eReal-norm-measurable"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-eReal-norm-endpoint-measurable", "A3-eReal-norm-finite-branch-measurable"]
source: "formalization/Formalization/EHP/Dependencies/ERealFiniteAE.lean"
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3ENormMeasurable.lean"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the measurable norm-integrand prerequisite for the a.e.-finiteness step"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "decomposed the case split into endpoint measurability and finite-branch composition children"}, {"status": "needs-check", "date": "2026-07-15", "observation": "the initial parent proof guessed unavailable measurable_piecewise"}, {"status": "proven", "date": "2026-07-15", "observation": "assembled the endpoint and finite branches with Measurable.piecewise and an explicit pointwise identification; ./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ENormMeasurable.lean exited 0"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-norm-endpoint-measurable.md|A3-eReal-norm-endpoint-measurable]]
- [[dependency-proofs/PT3/atoms/A3-eReal-norm-finite-branch-measurable.md|A3-eReal-norm-finite-branch-measurable]]

<!-- atom-query:graph-dependencies:end -->












































# A3 child: measurability of the EReal norm integrand

## Statement

If `u : α → EReal` is measurable, then the nonnegative extended-real
function `z ↦ eRealNorm (u z)` is measurable.

## Recovered proof step

Let `s = {⊥, ⊤}`. The endpoint and finite branches are measurable by the two
child atoms, and the pinned Mathlib API
`Measurable.piecewise hs htop hbranch` assembles them. An explicit
pointwise split on `x = ⊥ ∨ x = ⊤` identifies the resulting set-piecewise
function with `eRealNorm`. This identifies the exact `g` to which the
finite-integral a.e.-finiteness theorem is applied; it does not yet prove
that the integral is finite.

## Smaller children

- [endpoint predicate measurability](A3-eReal-norm-endpoint-measurable.md);
- [finite branch measurability](A3-eReal-norm-finite-branch-measurable.md);
- measurable composition under the restricted measure used by A3.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ENormMeasurable.lean`

The check exits 0 (with only the existing `unnecessarySimpa` linter warning).

## Source correspondence

This is the measurability premise used by `ae_lt_top` in the repository's
`ERealFiniteAE.lean` development.

## Dependencies

- the repository `ERealLIntegrable.measurable` field;
- the measurable-map composition theorem.

## Status

`proven`: the standalone Lean atom establishes measurability of
`eRealNorm : EReal → ℝ≥0∞` from the two completed branch children.
