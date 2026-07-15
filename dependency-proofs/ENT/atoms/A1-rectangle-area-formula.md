---
id: "A1-rectangle-area-formula"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-interval-length-formula"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated the bounded rectangle area formula"}, {"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "decomposed rectangle area into the one-dimensional interval-length child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-interval-length-formula.md|A1-interval-length-formula]]

<!-- atom-query:graph-dependencies:end -->



















































# A1 source atom: rectangle area formula

## Statement

For finite intervals `[a,b]` and `[c,d]`, the planar area of their rectangle
is `(b-a)(d-c)`.

## Human proof

The indicator of the rectangle factors into the indicators of the two
intervals. Tonelli, or direct iterated integration, gives the product of their
one-dimensional lengths, using `A1-interval-length-formula` for each factor.

## Source correspondence and verification

This is the finite-area child used by the compact horizontal transition
comparison in the NPS Section 6.1 estimate. No Lean check is appropriate
without the selected planar product-measure interface.
