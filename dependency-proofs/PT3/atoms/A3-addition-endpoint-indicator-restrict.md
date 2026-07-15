---
id: "A3-addition-endpoint-indicator-restrict"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-addition-endpoint-restrict-univ-nonzero", "A3-addition-endpoint-constant-top-lintegral"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3AdditionEndpointIndicatorRestrict.lean"
source: "Mathlib MeasureTheory integral indicator/restriction API"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the indicator-to-restricted-measure lower-integral rewrite"}, {"status": "proven", "date": "2026-07-15", "observation": "canonical narrow check passed with ./scripts/check-lean-file.sh"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-endpoint-restrict-univ-nonzero.md|A3-addition-endpoint-restrict-univ-nonzero]]
- [[dependency-proofs/PT3/atoms/A3-addition-endpoint-constant-top-lintegral.md|A3-addition-endpoint-constant-top-lintegral]]

<!-- atom-query:graph-dependencies:end -->























# A3 source child: top indicator rewrites to a restricted constant integral

## Statement

For measurable `s`,
`∫⁻ x, s.indicator (fun _ => ∞) x ∂μ`
equals
`∫⁻ _ : α, (∞ : ℝ≥0∞) ∂(μ.restrict s)`.

## Recovered proof step

Use the indicator integral theorem to rewrite the left side as the integral
over `s`, then use the definition of the restricted measure. This child is
kept separate because the exact rewrite theorem and its measurability
premise are independent of the endpoint contradiction.

## Role

This is the final adapter between the pointwise endpoint indicator and the
constant-top lower-integral evaluation.

## Source correspondence

Mathlib indicator-integral and restricted-measure identities; the endpoint
restriction step in the PT3 source proof.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3AdditionEndpointIndicatorRestrict.lean`
