---
id: "A3-negative-circle-exp-parametrization"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-negative-circle-product-measurable-space-affine"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3NegativeCircleProductMeasurableSpace.lean"
source: "Mathlib continuity and measurability of the exponential circle parametrization"
history: [{"status": "proven", "date": "2026-07-15", "observation": "proved measurability of the center-radius-angle exponential map on the product space; narrow check passed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-negative-circle-product-measurable-space-affine.md|A3-negative-circle-product-measurable-space-affine]]

<!-- atom-query:graph-dependencies:end -->
































# A3 child: exponential circle parametrization is measurable

## Statement

For `c : ℂ`, the map

```lean
fun p : ℝ × ℝ => c + (p.1 : ℂ) * Complex.exp ((p.2 : ℂ) * Complex.I)
```

is measurable on the product measurable space.

## Status

`proven`: this supplies the topological/measurable core of the circle
pullback; restriction to a radial interval remains a separate child.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3NegativeCircleProductMeasurableSpace.lean`
