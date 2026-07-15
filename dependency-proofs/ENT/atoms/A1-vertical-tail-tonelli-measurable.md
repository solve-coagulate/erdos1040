---
id: "A1-vertical-tail-tonelli-measurable"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-vertical-transition-finite-width"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the measurable product-region premise for the vertical Tonelli step"}]
source: "NPS Section 6.1, p. 26, vertical transition-layer decay estimate"
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-vertical-transition-finite-width.md|A1-vertical-transition-finite-width]]

<!-- atom-query:graph-dependencies:end -->


















































# A1 source atom: measurable finite-width product region

## Statement

For each vertical transition band `I` with finite interval width, the set
`[0,∞) × I` is Borel and has finite transverse measure. The nonnegative
function `(x,y) ↦ exp(-exp(x)/2)` on this product is measurable, so Tonelli's
theorem applies to its product integral.

## Human proof

Half-lines and bounded intervals are Borel. Their Cartesian product is a
Borel rectangle, and `I` has finite Lebesgue measure by the finite-width
child. The majorant depends continuously on `x` and is constant in `y`, so
it is measurable on the product; it is nonnegative. These are exactly the
measurability hypotheses needed before factoring the integral by Tonelli.

## Verification

This is a source decomposition, not a Lean theorem: the current ENT package
does not expose the chosen planar product-measure interface.
