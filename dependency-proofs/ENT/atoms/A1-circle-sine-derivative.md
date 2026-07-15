---
id: "A1-circle-sine-derivative"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: []
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated the sine-coordinate derivative in the circle tangent calculation"}]
---

# A1 source atom: sine coordinate derivative

## Statement

For every real `t`, the derivative of `sin t` is `cos t`.

## Human proof

This is the standard trigonometric derivative from one-dimensional calculus.
It is the second coordinate in `n'(t)=(-sin t, cos t)` for
`n(t)=(cos t,sin t)`.

## Dependencies and source correspondence

This is a smaller child of `A1-circle-quarter-turn-coordinate`; the companion
cosine-coordinate derivative remains separate. It is used in the positive
circle normal--tangent convention following the Cauchy boundary
parameterization.

No Lean check is appropriate until ENT chooses a boundary-coordinate
interface.
