---
id: "A3-addition-endpoint-restrict-univ-nonzero"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3AdditionEndpointRestrictUnivNonzero.lean"
source: "Mathlib measure restriction API"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the measure bridge from a nonzero set to a nonzero restricted universal set"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "materialized the measurable-set restriction evaluation as a focused Lean child"}, {"status": "proven", "date": "2026-07-15", "observation": "canonical narrow check passed with ./scripts/check-lean-file.sh"}]
---

# A3 source child: restriction of a nonzero measurable set is nonzero

## Statement

For a measurable set `s`, `μ s ≠ 0` is equivalent to
`(μ.restrict s) Set.univ ≠ 0`.

## Recovered proof step

Use the restriction evaluation on measurable sets:
`(μ.restrict s) Set.univ = μ (univ ∩ s) = μ s`. The pinned API simplifies the
universal intersection directly.

## Role

This is the measure bridge needed to apply the constant-`∞` lower-integral
formula to the restriction of `μ` to the endpoint set.

## Source correspondence

Mathlib restricted-measure evaluation on `Set.univ`; the endpoint-level
measure bridge in the PT3 source proof.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3AdditionEndpointRestrictUnivNonzero.lean`
