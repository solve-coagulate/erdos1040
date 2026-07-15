---
id: "A3-eReal-norm-finite-branch-measurable"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-eReal-norm-endpoint-measurable", "A3-eReal-toReal-measurable"]
source: "formalization/Formalization/EHP/Dependencies/ERealFiniteAE.lean; Mathlib EReal.toReal and ENNReal.ofReal API"
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3ERealFiniteBranchMeasurable.lean"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the finite-valued branch and its measurable composition obligations"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the exact pinned Mathlib child: measurable_ereal_toReal is global, so endpoint restriction is not a separate API obligation"}, {"status": "proven", "date": "2026-07-15", "observation": "focused check succeeded with ./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealFiniteBranchMeasurable.lean"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-norm-endpoint-measurable.md|A3-eReal-norm-endpoint-measurable]]
- [[dependency-proofs/PT3/atoms/A3-eReal-toReal-measurable.md|A3-eReal-toReal-measurable]]

<!-- atom-query:graph-dependencies:end -->












































# A3 child: finite branch of `eRealNorm` is measurable

## Statement

On the complement of the endpoint set, the map

```text
x ↦ ENNReal.ofReal |x.toReal|
```

is measurable as an `EReal → ℝ≥0∞` function. Consequently, for measurable
`u : α → EReal`, its composition with `u` is measurable on the finite branch.

## Recovered proof step

Use measurability of `EReal.toReal` on the finite branch, followed by
measurability of absolute value, `ENNReal.ofReal`, and composition. Combine
this with the endpoint branch using the measurable endpoint predicate child.
The resulting case split is exactly the integrand required by
`ERealLIntegrable.measurable`.

## Smaller children

- [global measurability of `EReal.toReal`](A3-eReal-toReal-measurable.md);
- measurable composition with `abs` and `ENNReal.ofReal`;
- the measurable piecewise assembly with the endpoint branch.

## Source correspondence

This is the non-endpoint branch of
`Formalization.EHP.Dependencies.ERealFiniteAE.eRealNorm`.

## Dependencies

- `A3-eReal-norm-endpoint-measurable`;
- the selected measurable `EReal.toReal` theorem.

## Status

`proven`: the standalone theorem establishes the measurable finite branch using
the global `measurable_ereal_toReal` theorem, absolute value, and
`ENNReal.ofReal`.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealFiniteBranchMeasurable.lean`
