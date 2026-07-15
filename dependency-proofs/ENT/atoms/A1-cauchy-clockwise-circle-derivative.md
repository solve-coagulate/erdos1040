---
id: "A1-cauchy-clockwise-circle-derivative"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-circle-normal-tangent-convention"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "recovered the derivative of the clockwise inner-circle parameterization"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-circle-normal-tangent-convention.md|A1-cauchy-circle-normal-tangent-convention]]

<!-- atom-query:graph-dependencies:end -->


























































# A1 source atom: clockwise circle derivative

## Statement

For `ε>0`, the clockwise parameterization of the circle centered at `z` is
`w(t)=z+ε exp(-i t)`, `0≤t≤2π`, and

```text
w'(t) = -i ε exp(-i t).
```

In particular, after multiplying by the reciprocal,
`(w(t)-z)^(-1) w'(t) = -i`.

## Human proof

Differentiate `exp(-i t)` by the chain rule. Since `w(t)-z=ε exp(-i t)`
and `ε>0`, division by this nonzero factor cancels both `ε` and the
exponential, leaving `-i`.

## Dependencies and smaller children

- `A1-cauchy-circle-normal-tangent-convention` for why the sign is clockwise;
- the chain rule for the complex exponential;
- `ε>0`, hence `ε exp(-it) ≠ 0`.

## Source correspondence and verification

This is the differential calculation suppressed in the inner-boundary term
following NPS (6.5), Section 6.1, p. 26. No Lean check is appropriate for
the current ENT source-only boundary calculation.
