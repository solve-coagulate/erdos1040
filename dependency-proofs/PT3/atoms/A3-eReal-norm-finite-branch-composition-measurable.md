---
id: "A3-eReal-norm-finite-branch-composition-measurable"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-eReal-toReal-measurable"]
source: "formalization/Formalization/EHP/Dependencies/ERealFiniteAE.lean; Mathlib measurable composition API"
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3ERealFiniteBranchMeasurable.lean"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated measurable composition of EReal.toReal, absolute value, and ENNReal.ofReal"}, {"status": "needs-check", "date": "2026-07-15", "observation": "./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealFiniteBranchMeasurable.lean failed because the imported proven wrapper has no .olean object file in the current narrow-check environment"}, {"status": "proven", "date": "2026-07-15", "observation": "made the Lean file self-contained with import Mathlib, preserving dependency metadata; ./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealFiniteBranchMeasurable.lean exited 0"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-toReal-measurable.md|A3-eReal-toReal-measurable]]

<!-- atom-query:graph-dependencies:end -->









































# A3 child: finite-branch composition is measurable

## Statement

The map `x ↦ ENNReal.ofReal |x.toReal|` is measurable from `EReal` to
`ℝ≥0∞`.

## Proof

The self-contained Lean atom imports `Mathlib` directly and composes the
measurable `EReal.toReal` map with measurable absolute value and the measurable
`ENNReal.ofReal` map. This avoids dependence on a sibling wrapper's `.olean`
file during the narrow check.

## Source correspondence

This is the finite-valued branch of `eRealNorm` in
`Formalization.EHP.Dependencies.ERealFiniteAE`.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealFiniteBranchMeasurable.lean`

## Status

`proven`: the self-contained file passes the canonical narrow check with exit
code 0.
