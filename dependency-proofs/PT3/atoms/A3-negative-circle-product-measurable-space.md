---
id: "A3-negative-circle-product-measurable-space"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-negative-circle-parametrization"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3NegativeCircleProductMeasurableSpace.lean"
source: "Ransford §§2.5–2.6 local-integrability argument; Mathlib product measurable space"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the product-space measurable structure required for radial-circle composition"}, {"status": "proven", "date": "2026-07-15", "observation": "proved measurability of the affine and exponential circle parametrizations; canonical narrow Lean check passed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-negative-circle-parametrization.md|A3-negative-circle-parametrization]]

<!-- atom-query:graph-dependencies:end -->


































# A3 child: product-space interface for the circle pullback

## Statement

Use the product measurable space on the chosen radius-angle domain, with
radius variable `r : ℝ` and angle variable `θ : ℝ`. The continuous map
`(r, θ) ↦ c + r • exp (θ * I)` from this product space to `ℂ` is measurable.

## Exact proof obligation

Both maps are compositions of measurable coordinate projections, real-to-
complex coercions, complex arithmetic, and (for the second map) the complex
exponential. `fun_prop` discharges these composition goals for the product
measurable space. Restriction to a measurable radial-angle domain remains a
separate adapter step.

## Smaller children

- the product measurable-space instance on `ℝ × ℝ`;
- continuity-implies-measurability for the parametrization;
- measurability of restriction to `Ioc 0 R`.

## Status and verification

`proven`: the product-space maps are measurable. The choice between a product
restriction and a subtype for the later domain adapter remains separate.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3NegativeCircleProductMeasurableSpace.lean`

## Source correspondence

Ransford §§2.5–2.6; the Mathlib product-measurable-space step in the PT3
local-integrability argument.
