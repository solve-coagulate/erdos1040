---
id: "A3-addition-endpoint-constant-top-lintegral"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-addition-endpoint-restrict-univ-nonzero"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3AdditionEndpointConstantTopLIntegral.lean"
source: "Mathlib MeasureTheory integral API"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the nonzero-measure constant-top lower-integral evaluation"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "matched the pinned Mathlib API: lintegral_const rewrites the value to ⊤ * ν univ, and nonzero ν univ forces the product to ⊤"}, {"status": "proven", "date": "2026-07-15", "observation": "canonical narrow check passed with ./scripts/check-lean-file.sh"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-endpoint-restrict-univ-nonzero.md|A3-addition-endpoint-restrict-univ-nonzero]]

<!-- atom-query:graph-dependencies:end -->























# A3 source child: constant top has infinite lower integral

## Statement

If `ν Set.univ ≠ 0`, then
`∫⁻ _ : α, (∞ : ℝ≥0∞) ∂ν = ∞`.

## Recovered proof step

Apply the pinned theorem `MeasureTheory.lintegral_const` at the value `⊤`:

```text
∫⁻ _ : α, (⊤ : ℝ≥0∞) ∂ν = ⊤ * ν Set.univ.
```

Since `ν Set.univ ≠ 0`, `ENNReal.top_mul` evaluates the right-hand side to
`⊤`. The theorem has no extra measurability or sigma-finiteness hypothesis.

## Role

Together with the restriction bridge, this evaluates the top indicator on a
positive-measure endpoint set.

## Smaller children

- `MeasureTheory.lintegral_const` at `c = ⊤`;
- `ENNReal.top_mul` with `ν Set.univ ≠ 0`.

## Source correspondence

Mathlib `MeasureTheory.lintegral` constant-top evaluation; the endpoint-level
contradiction in the PT3 local-integrability argument.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3AdditionEndpointConstantTopLIntegral.lean`
