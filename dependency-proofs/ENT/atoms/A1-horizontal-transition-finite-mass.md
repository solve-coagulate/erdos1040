---
id: "A1-horizontal-transition-finite-mass"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-horizontal-rectangle-area", "A1-horizontal-transition-rectangle-cover"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "refined into a rectangle comparison child"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "added explicit bounded horizontal cover child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-horizontal-rectangle-area.md|A1-horizontal-rectangle-area]]
- [[dependency-proofs/ENT/atoms/A1-horizontal-transition-rectangle-cover.md|A1-horizontal-transition-rectangle-cover]]

<!-- atom-query:graph-dependencies:end -->




























































# A1 source atom: finite mass of the bounded horizontal transition

## Status

`source-needed-for-decomposition`

## Statement

On the horizontal transition part of `Π'' \ Π'`, where `-1 < x ≤ 0` and
`|y| ≤ 4π/3`, the layer majorant

```text
M(x,y) = |exp(exp(x + i y))| · |∂̄χ(x + i y)|
```

has finite area integral.

## Human proof

The region is contained in the bounded rectangle
`[-1,0] × [-4π/3,4π/3]`. On this rectangle,
`|exp(exp(x+i y))| = exp(exp(x) cos y)` is bounded by `exp(exp 0)=e`,
because `cos y ≤ 1` and `x ≤ 0`. If `|∂̄χ| ≤ B`, then `M ≤ eB`.
The rectangle has finite area, so comparison with the constant `eB` proves
finite mass.

## Dependencies and smaller children

- the modulus identity in `A1-layer-modulus-identity`;
- `cos y ≤ 1` and monotonicity of `exp`;
- a finite uniform bound `B` for `∂̄χ` from the cutoff atom;
- finite area of a bounded rectangle.

This is the bounded piece only; it does not address the unbounded vertical
transition or the Cauchy kernel.

## Source correspondence

This is the compact horizontal-transition contribution to the boundedness
assertion after NPS (6.5), §6.1, p. 26.

## Verification

No Lean check is appropriate yet: the current ENT formalization has no
two-dimensional area-measure or smooth-cutoff interface for `χ`.
