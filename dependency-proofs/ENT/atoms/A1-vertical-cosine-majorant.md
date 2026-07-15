---
id: "A1-vertical-cosine-majorant"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-exp-monotonicity-step"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the vertical-transition exponential majorant from the cosine interval bound"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "decomposed the majorant into the scalar monotone-exponential child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-exp-monotonicity-step.md|A1-exp-monotonicity-step]]

<!-- atom-query:graph-dependencies:end -->





























































# A1 source atom: vertical-transition exponential majorant

## Statement

If `x ≥ 0` and `|y| ∈ [2π/3,4π/3]`, then
`exp(exp x cos y) ≤ exp(-exp x / 2)`.

## Human proof

The cosine interval estimate gives `cos y ≤ -1/2` on the stated vertical
transition bands. The scalar multiplication and monotone-exponential step is
recorded in `A1-exp-monotonicity-step`, giving the result.

## Dependencies and smaller children

- the already checked cosine interval bound;
- nonnegativity of `exp x`;
- monotonicity of the real exponential.

## Source correspondence and verification

This is the pointwise reduction used in the “decays rapidly” sentence after
NPS (6.5), Section 6.1. It is not a Lean atom yet because the surrounding
source contract uses the planar transition set and area integral.
