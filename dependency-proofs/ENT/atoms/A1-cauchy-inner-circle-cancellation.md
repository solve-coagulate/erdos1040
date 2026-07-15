---
id: "A1-cauchy-inner-circle-cancellation"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-clockwise-circle-derivative"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated reciprocal-kernel and circle-differential cancellation"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-clockwise-circle-derivative.md|A1-cauchy-clockwise-circle-derivative]]

<!-- atom-query:graph-dependencies:end -->


























































# A1 source atom: inner-circle reciprocal cancellation

## Statement

Under the clockwise parameterization `w(t)=z+ε exp(-it)`, the reciprocal
factor in the normalized Cauchy kernel and the circle differential cancel:

```text
(w(t)-z)^(-1) dw(t) = -i dt.
```

Consequently, after the `1/π` normalization and the boundary-form
convention, the constant term in the inner-circle contribution has the fixed
negative sign used in the Cauchy fundamental-solution calculation.

## Human proof

Differentiate `w(t)` to obtain `dw(t)=-iε exp(-it)dt`. Since
`w(t)-z=ε exp(-it)`, division cancels both `ε` and the exponential factor.
The remaining sign is `-i`; the additional orientation/sign from the boundary
form is handled by the parent boundary-sign atom.

## Dependencies and smaller children

- the clockwise circle parameterization;
- elementary complex differentiation and nonzero division.

## Source correspondence and verification

This recovers the reciprocal-kernel cancellation suppressed in the boundary
calculation following NPS (6.5), Section 6.1, p. 26. No Lean check is
appropriate: punctured planar boundary forms are not represented in ENT.
