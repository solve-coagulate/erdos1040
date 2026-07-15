---
id: "A1-cutoff-product-symmetry"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cutoff-horizontal-step", "A1-cutoff-vertical-step", "A1-cutoff-dbar-product-calculation"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split the coordinate dbar calculation into a child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cutoff-horizontal-step.md|A1-cutoff-horizontal-step]]
- [[dependency-proofs/ENT/atoms/A1-cutoff-vertical-step.md|A1-cutoff-vertical-step]]
- [[dependency-proofs/ENT/atoms/A1-cutoff-dbar-product-calculation.md|A1-cutoff-dbar-product-calculation]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: product cutoff and support geometry

## Status

`source-needed-for-decomposition`

## Statement

Let `a` be the horizontal step and `b` the even vertical step. The function

\[
\chi(x+iy)=a(x)b(y)
\]

is smooth and real-valued, equals one on
`Π'={x>0, |y|≤2π/3}`, vanishes outside
`Π''={x>-1, |y|≤4π/3}`, and satisfies
`χ(\bar z)=χ(z)`. Its first derivatives are bounded and supported in
`Π''\setminus Π'`.

## Human proof

The product rule gives
`∂xχ=a'(x)b(y)` and `∂yχ=a(x)b'(y)`. The plateau values of `a` and `b`
give the one and zero regions; the derivative supports lie in the horizontal
or vertical transition strips, hence in `Π''\setminus Π'`. Since `b` is even
and all factors are real-valued, conjugating `x+iy` changes `y` to `-y` and
leaves `χ` unchanged. Boundedness follows from boundedness of the factors and
their derivatives.

## Dependencies and smaller children

- `A1-cutoff-horizontal-step`;
- `A1-cutoff-vertical-step`;
- product and conjugation rules for smooth real-valued functions on `ℝ²`;
- the elementary set inclusions for the two transition strips.

## Source correspondence

This recovers the cutoff properties used immediately before (6.5) in NPS
§6.1, pp. 25–26. It makes explicit the symmetry that is needed later for the
real-axis clause.

## Verification

No Lean check: no `ℂ ≃ ℝ × ℝ` smooth-coordinate cutoff interface or support
predicate for `∂̄χ` exists in the ENT dependency package.
