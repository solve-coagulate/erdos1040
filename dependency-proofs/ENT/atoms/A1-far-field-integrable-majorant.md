---
id: "A1-far-field-integrable-majorant"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-reciprocal-far-field", "A1-layer-integrability-split"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the far-field Cauchy-kernel comparison as an integral bound"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-reciprocal-far-field.md|A1-cauchy-reciprocal-far-field]]
- [[dependency-proofs/ENT/atoms/A1-layer-integrability-split.md|A1-layer-integrability-split]]

<!-- atom-query:graph-dependencies:end -->





























































# A1 source atom: far-field Cauchy majorant

## Statement

On the region where `|z-ζ| ≥ 1`,
`|exp(exp ζ) ∂̄χ(ζ)/(z-ζ)| ≤ |exp(exp ζ) ∂̄χ(ζ)|`.
Consequently, any integrable layer majorant gives an absolutely integrable
far-field Cauchy contribution.

## Human proof

Take absolute values and use `1/|z-ζ| ≤ 1` from the reciprocal far-field
atom. The right-hand side is exactly the layer majorant. Restricting an
integrable nonnegative function to the far-field region preserves finite
integrability by measure monotonicity.

## Dependencies and smaller children

- `A1-cauchy-reciprocal-far-field`;
- `A1-layer-integrability-split`;
- absolute-value multiplicativity and restriction monotonicity for integrals.

## Source correspondence and verification

This recovers the far-field half of the boundedness assertion following NPS
(6.5), Section 6.1. No narrow Lean check is honest until the Cauchy integral is
represented in the selected complex-plane measure interface.
