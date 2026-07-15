---
id: "A1-cauchy-inner-boundary-orientation"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-circle-normal-tangent-convention"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated induced orientation of the puncture boundary"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-circle-normal-tangent-convention.md|A1-cauchy-circle-normal-tangent-convention]]

<!-- atom-query:graph-dependencies:end -->


























































# A1 source atom: induced orientation of an inner circle

## Statement

Let `D` be a positively oriented planar domain and remove the closed disk
`\overline{B(z,ε)}` from its interior. The boundary orientation induced on
the inner component `|w-z|=ε` is clockwise, hence it is parameterized by
`w(t)=z+ε exp(-it)` for `0≤t≤2π`.

## Human proof

The outward normal for the punctured domain points into the removed disk on
the inner boundary. The positive tangent is obtained by rotating this normal
counterclockwise, which reverses the usual counterclockwise orientation of
the circle viewed as the boundary of the disk. Equivalently, reversing the
standard parameterization `z+ε exp(it)` gives the displayed clockwise
parameterization.

## Dependencies and smaller children

- orientation convention for positively oriented planar boundaries;
- the elementary tangent/normal relation for a circle.

## Source correspondence and verification

This is the orientation step suppressed in the Cauchy fundamental-solution
calculation following NPS (6.5), Section 6.1, p. 26. No Lean check is
appropriate: the ENT package has no planar boundary-orientation interface.
