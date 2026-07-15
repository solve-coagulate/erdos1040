---
id: "A3-addition-endpoint-lintegral-monotonicity"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-addition-endpoint-indicator-le"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3AdditionEndpointLIntegralMonotonicity.lean"
source: "Mathlib MeasureTheory integral monotonicity API"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the lower-integral monotonicity application from the endpoint indicator inequality"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "materialized the pointwise lower-integral monotonicity child for a focused Lean check"}, {"status": "proven", "date": "2026-07-15", "observation": "canonical narrow check passed with ./scripts/check-lean-file.sh"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-endpoint-indicator-le.md|A3-addition-endpoint-indicator-le]]

<!-- atom-query:graph-dependencies:end -->























# A3 source child: lower-integral monotonicity

## Statement

For measurable nonnegative functions `f g` with `f ≤ g` pointwise,
`∫⁻ x, f x ∂μ ≤ ∫⁻ x, g x ∂μ`.

## Recovered proof step

Apply the primed monotonicity theorem for `MeasureTheory.lintegral` to the
pointwise bound supplied by `A3-addition-endpoint-indicator-le`, converting it
to an a.e. inequality with `Filter.Eventually.of_forall`.

## Role

This is the exact bridge from the endpoint indicator lower integral to the
whole-space integral of `g`.

## Source correspondence

Mathlib `MeasureTheory.lintegral` monotonicity; the positive-measure endpoint
contradiction in the PT3 source proof.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3AdditionEndpointLIntegralMonotonicity.lean`
