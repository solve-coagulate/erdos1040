---
id: "A1-exp-monotonicity-step"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-layer-cosine-interval-bound", "A1-layer-modulus-identity"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated the monotone-exponential scalar step in the vertical majorant"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-layer-cosine-interval-bound.md|A1-layer-cosine-interval-bound]]
- [[dependency-proofs/ENT/atoms/A1-layer-modulus-identity.md|A1-layer-modulus-identity]]

<!-- atom-query:graph-dependencies:end -->



















































# A1 source atom: monotone exponential step

## Statement

If `x ≥ 0`, `cos y ≤ -1/2`, and `exp x cos y ≤ -exp x/2`, then
`exp (exp x cos y) ≤ exp (-exp x/2)`.

## Human proof

The real exponential is monotone. Apply that monotonicity to the displayed
exponent inequality. The latter follows by multiplying the cosine inequality
by the nonnegative number `exp x`.

## Dependencies and source correspondence

This is the scalar order child of `A1-vertical-cosine-majorant`; the cosine
bound is supplied by the existing interval-bound atom. No Lean check is
appropriate until the source majorant is represented in the ENT interface.
