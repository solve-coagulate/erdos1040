---
id: "A1-cauchy-circle-normal-tangent-convention"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-circle-quarter-turn-coordinate"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "recovered the circle normal/tangent convention needed for the puncture orientation"}, {"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "split the Euclidean quarter-turn calculation into a durable child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-circle-quarter-turn-coordinate.md|A1-circle-quarter-turn-coordinate]]

<!-- atom-query:graph-dependencies:end -->






















































# A1 source atom: circle normal–tangent convention

## Statement

For the positively oriented boundary of a planar domain, the ordered pair
`(outward unit normal, positively oriented unit tangent)` is obtained from the
normal by a counterclockwise quarter-turn. On the circle
`w(t)=z+ε exp(i t)`, the outward normal of the disk is `exp(i t)` and the
counterclockwise tangent is `i exp(i t)`.

## Human proof

Identify `ℂ` with `ℝ²` and write `n(t)=(cos t,sin t)`. A
counterclockwise quarter-turn sends this to `(-sin t,cos t)`, which is the
unit derivative of `(cos t,sin t)`. Scaling and translating gives the stated
circle formula. For an inner boundary of a punctured domain, the domain's
outward normal is the negative of the disk's outward normal, so the induced
tangent is reversed.

## Dependencies and smaller children

- the Euclidean identification `ℂ ≃ ℝ²`;
- the elementary quarter-turn formula in `ℝ²`;
- differentiation of `cos` and `sin`.

## Source correspondence and verification

This convention is the orientation step suppressed in the Cauchy
fundamental-solution calculation following NPS (6.5), Section 6.1, p. 26.
No Lean check is appropriate: the selected ENT formalization has no planar
boundary-orientation interface.
