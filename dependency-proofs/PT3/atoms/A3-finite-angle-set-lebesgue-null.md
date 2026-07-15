---
id: "A3-finite-angle-set-lebesgue-null"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
source: "Ransford §§2.5–2.6 exceptional angular parameter step"
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3FiniteSetLebesgueNull.lean"
history: [{"status": "proven", "date": "2026-07-15", "observation": "isolated and checked the finite-set Lebesgue-null child with ./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3FiniteSetLebesgueNull.lean"}]
---

# A3 child: finite angle sets are Lebesgue-null

## Statement

Every finite subset of `ℝ` has zero Lebesgue measure.

## Proof

This is the pinned Mathlib theorem `Set.Finite.measure_zero` for volume on
`ℝ`.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3FiniteSetLebesgueNull.lean`

## Source correspondence

This is the finite-set measure step needed after proving that a circle pole has
at most one angle parameter.
