---
id: "A1-circle-quarter-turn-coordinate"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-circle-sine-derivative"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated the coordinate quarter-turn calculation for the positive circle tangent"}, {"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "decomposed the second coordinate into the sine derivative child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-circle-sine-derivative.md|A1-circle-sine-derivative]]

<!-- atom-query:graph-dependencies:end -->



















































# A1 source atom: quarter-turn coordinate calculation

## Statement

For `n(t)=(cos t,sin t)`, the counterclockwise quarter-turn is
`J n(t)=(-sin t,cos t)`, and this equals the derivative of `n`.

## Human proof

The standard rotation matrix is `J(a,b)=(-b,a)`. Applying it to `n(t)` gives
`(-sin t,cos t)`. Differentiating coordinatewise gives the same pair. The
sine-coordinate part is recorded in `A1-circle-sine-derivative`.

## Source correspondence and verification

This is the elementary coordinate child of the circle normal--tangent
convention used in the punctured-disk Cauchy calculation. No Lean check is
appropriate before ENT selects a planar boundary interface.
