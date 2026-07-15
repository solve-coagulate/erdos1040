---
id: "A3-finite-lintegral-addition"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-eReal-integrability-packaging-part-integrals-measurable"]
source: "Mathlib MeasureTheory lintegral_add_left/lintegral_add_right"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated finite lower-integral addition from EReal norm packaging"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-integrability-packaging-part-integrals-measurable.md|A3-eReal-integrability-packaging-part-integrals-measurable]]

<!-- atom-query:graph-dependencies:end -->









# A3 source child: finite lower integral of a sum

## Statement

For measurable nonnegative functions `p q : α → ℝ≥0∞`, if both lower
integrals are finite, then the lower integral of `fun x => p x + q x` is finite.

## Recovered proof

Invoke the appropriate measurable-function lower-integral addition theorem to
rewrite the integral of the pointwise sum as the sum of the two integrals.
Finiteness of each summand gives finiteness of their `ℝ≥0∞` sum. This is the
precise arithmetic core used before applying monotonicity to the `eRealNorm`
bound.

## Smaller children

- the exact `lintegral_add_left` or `lintegral_add_right` hypotheses;
- finite addition in `ℝ≥0∞`;
- monotonicity from the norm bound to the packaged integral.

## Status and Lean boundary

`source-needed-for-decomposition`: the project’s positive/negative branch
functions and endpoint convention are not yet fixed sufficiently for a stable
Lean atom.

## Source correspondence

This is the lower-integral reassembly step in
`A3-eReal-integrability-packaging-part-integrals`.
