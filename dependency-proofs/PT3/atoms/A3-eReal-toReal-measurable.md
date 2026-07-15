---
id: "A3-eReal-toReal-measurable"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
source: "Mathlib.MeasureTheory.Constructions.BorelSpace.Real.measurable_ereal_toReal"
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3ERealToRealMeasurable.lean"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the exact Mathlib measurability theorem needed by the finite eRealNorm branch"}, {"status": "needs-check", "date": "2026-07-15", "observation": "wrote the standalone wrapper theorem for the pinned Mathlib API"}, {"status": "proven", "date": "2026-07-15", "observation": "focused check succeeded with ./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealToRealMeasurable.lean"}]
---
# A3 child: `EReal.toReal` is measurable

## Statement

The map `EReal.toReal : EReal → ℝ` is measurable for the Borel measurable
structures. The pinned Mathlib checkout provides this globally, so no separate
restriction away from `{⊥, ⊤}` is needed for the finite branch.

## Proof

Use Mathlib's `measurable_ereal_toReal` theorem directly.

## Source correspondence

This is the `EReal.toReal` composition child of
`A3-eReal-norm-finite-branch-measurable`.

## Lean verification

Intended canonical check:

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealToRealMeasurable.lean`

## Status

`proven`.
