---
id: "A1-cauchy-inner-circle-parameterization"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-boundary-circle-sign"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated circle parameterization and induced clockwise orientation"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-boundary-circle-sign.md|A1-cauchy-boundary-circle-sign]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: inner-circle parameterization and sign

## Statement

On the inner boundary of a punctured disk centered at `z`, the induced
orientation is clockwise. With `w = z + ε exp(i t)`, `0 ≤ t ≤ 2π`, the
reciprocal factor in the normalized Cauchy kernel cancels the radial factor
from `dw`, and the boundary contribution tends to the negative evaluation
term `-φ(z)` as `ε ↓ 0`.

## Human proof

The positively oriented boundary of the punctured domain traverses the hole
clockwise, so use `w(t)=z+ε exp(-it)` (equivalently use the positive
parameterization with a minus sign in the oriented integral). Then
`z-w` contributes a factor of order `ε exp(-it)` and the differential
contributes `-i ε exp(-it) dt`. Their quotient is constant up to the fixed
orientation sign. Continuity gives `φ(w)=φ(z)+o(1)` uniformly in `t`; the
integrated remainder is `o(1)`. The normalization `1/π` and the standard
boundary form produce `-φ(z)`.

## Dependencies and smaller children

- the induced orientation convention for a punctured planar domain;
- the circle parameterization and its differential;
- continuity of the test function at `z`;
- the normalized Cauchy boundary form.

## Source correspondence

This recovers the sign hidden in the compressed `∂̄` assertion after NPS
(6.5), Section 6.1, p. 26, and is the calculation used by
`A1-cauchy-boundary-circle-sign`.

## Verification

No Lean check: planar boundary forms, orientations, and punctured-domain
Stokes are not represented in the selected ENT formalization.
