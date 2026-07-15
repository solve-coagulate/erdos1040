---
id: "A3-addition-positive-part-lintegral-mono-ae"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-addition-mean-positive-branch-order"]
source: "Mathlib MeasureTheory lintegral_mono_ae; Ransford §§2.5–2.6"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the exact almost-everywhere lower-integral monotonicity obligation from positive circle-mean addition"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-mean-positive-branch-order.md|A3-addition-mean-positive-branch-order]]

<!-- atom-query:graph-dependencies:end -->








# A3 source child: positive-part lower-integral monotonicity almost everywhere

## Statement

If measurable nonnegative functions `p q : α → ℝ≥0∞` satisfy `p ≤ q` almost
everywhere, then `∫⁻ x, p x ∂μ ≤ ∫⁻ x, q x ∂μ`.

## Recovered proof

Use the selected `lintegral_mono_ae` theorem directly. In the circle-mean
application, the comparison is obtained outside the finite union of endpoint
levels; the endpoint-union nullity converts the finite-branch pointwise order
into the required almost-everywhere inequality before this child is invoked.

## Smaller children

- identify the exact nonnegative branch functions;
- convert endpoint-union nullity to an `ae` comparison;
- match the measure and measurability arguments to the pinned API.

## Status and Lean boundary

`source-needed-for-decomposition`: the source-facing branch representation is
not yet fixed, so attaching a Lean theorem would risk changing the interface.

## Source correspondence

This is the lower-integral monotonicity step in
`A3-addition-mean-positive-lintegral-monotonicity`.
