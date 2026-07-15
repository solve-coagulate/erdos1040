---
id: "A1-cutoff-dbar-product-calculation"
package: ENT
kind: source
status: source-needed-for-decomposition
depends_on: ["A1-cutoff-horizontal-step", "A1-cutoff-vertical-step", "A1-cutoff-bump-derivative-bound"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the coordinate calculation for the normalized dbar convention"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cutoff-horizontal-step.md|A1-cutoff-horizontal-step]]
- [[dependency-proofs/ENT/atoms/A1-cutoff-vertical-step.md|A1-cutoff-vertical-step]]
- [[dependency-proofs/ENT/atoms/A1-cutoff-bump-derivative-bound.md|A1-cutoff-bump-derivative-bound]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: cutoff `dbar` calculation

## Statement

For `chi(x+iy)=a(x)b(y)` and the convention
`dbar=(partial_x+i partial_y)/2`,

`dbar chi = (a'(x)b(y) + i a(x)b'(y))/2`.

If `a,b` and their first derivatives are bounded, then `dbar chi` is bounded
and supported in the union of the horizontal and vertical transition layers.

## Human proof

Apply the ordinary product rule separately in the real coordinates `x,y`.
The support assertion follows because each summand contains one of `a'` or
`b'`; the bound follows from the triangle inequality and the bounds on the
factors. The factor `1/2` is part of the stated convention and must not be
absorbed into the later Cauchy-transform normalization.

## Dependencies and smaller children

- `A1-cutoff-product-symmetry`;
- `A1-cutoff-bump-derivative-bound`;
- coordinate product rule and triangle inequality.

## Source correspondence and verification

This expands the derivative information compressed immediately before NPS
(6.5), Section 6.1. No Lean check is appropriate without the planar smooth
coordinate interface.
