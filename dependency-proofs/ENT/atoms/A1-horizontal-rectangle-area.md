---
id: "A1-horizontal-rectangle-area"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-layer-modulus-identity", "A1-rectangle-area-formula"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the finite-area rectangle comparison for the compact horizontal transition"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split the finite-area comparison at the rectangle area formula"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-layer-modulus-identity.md|A1-layer-modulus-identity]]
- [[dependency-proofs/ENT/atoms/A1-rectangle-area-formula.md|A1-rectangle-area-formula]]

<!-- atom-query:graph-dependencies:end -->





























































# A1 source atom: compact horizontal rectangle comparison

## Statement

Let `R = [-1,0] × [-4π/3,4π/3]`. If `B ≥ 0`, then
`∫_R B exp(exp x cos y) dA ≤ B * e * area(R) < ∞`.

## Human proof

On `R`, `x ≤ 0` and `cos y ≤ 1`, so `exp x cos y ≤ 1`. Monotonicity of the
real exponential gives `exp(exp x cos y) ≤ e`. The integrand is therefore
bounded by `B e`; the rectangle has finite area, so comparison proves
finiteness.

## Dependencies and smaller children

- `A1-layer-modulus-identity` for the modulus reduction;
- `cos y ≤ 1` and monotonicity of `exp`;
- finite area of a bounded rectangle.

## Source correspondence and verification

This is the compact horizontal piece of the NPS Section 6.1 boundedness
estimate. No Lean check is appropriate until ENT selects a planar area-measure
interface.
