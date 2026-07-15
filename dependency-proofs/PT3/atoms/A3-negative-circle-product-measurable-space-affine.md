---
id: "A3-negative-circle-product-measurable-space-affine"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3NegativeCircleProductMeasurableSpace.lean"
source: "Mathlib product measurable space and continuity of the complex affine parametrization"
history: [{"status": "proven", "date": "2026-07-15", "observation": "isolated the continuous, hence measurable, affine radius-angle map on the product space; narrow check passed"}]
---

# A3 child: affine radius-angle map is measurable

## Statement

The map

```lean
fun p : ℝ × ℝ => (p.1 : ℂ) + (p.2 : ℂ) * Complex.I
```

is measurable for the product measurable space.

## Status

`proven`: this is the product-space measurable-map child needed before the
full circle pullback and its restricted-domain bookkeeping.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3NegativeCircleProductMeasurableSpace.lean`
