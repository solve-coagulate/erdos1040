---
id: "A1-vertical-tail-product-integral"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-double-exponential-tail-integrability", "A1-vertical-cosine-majorant", "A1-vertical-transition-finite-width", "A1-vertical-tail-tonelli-measurable"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the Tonelli/product-measure step after the vertical pointwise majorant"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-double-exponential-tail-integrability.md|A1-double-exponential-tail-integrability]]
- [[dependency-proofs/ENT/atoms/A1-vertical-cosine-majorant.md|A1-vertical-cosine-majorant]]
- [[dependency-proofs/ENT/atoms/A1-vertical-transition-finite-width.md|A1-vertical-transition-finite-width]]
- [[dependency-proofs/ENT/atoms/A1-vertical-tail-tonelli-measurable.md|A1-vertical-tail-tonelli-measurable]]

<!-- atom-query:graph-dependencies:end -->





























































# A1 source atom: vertical-tail product integral

## Statement

For a bounded interval `I` and `g(x)=exp(-exp x/2)`, the majorant on
`[0,∞)×I` has finite area integral whenever `∫₀^∞ g(x) dx < ∞`.

## Human proof

The function is nonnegative and measurable and depends only on `x`. Tonelli
identifies its product integral with `length(I) * ∫₀^∞ g(x) dx`. The interval
length is finite, and the second factor is finite by the double-exponential
tail atom, so the product is finite.

## Dependencies and smaller children

- `A1-vertical-cosine-majorant`;
- Tonelli for nonnegative product integrals;
- the finite interval-length formula;
- `A1-double-exponential-tail-integrability`.

## Source correspondence and verification

This is the finite-width lift of the vertical part of the NPS Section 6.1
decay estimate. Lean checking remains inappropriate without the selected
planar product-measure interface.
