---
id: "A1-flat-bump-exponential-domination"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: []
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the endpoint estimate needed for flat extension"}]
---
# A1 source atom: exponential domination at bump endpoints

## Statement

For every integer `m≥0`,

`(1-t^2)^(-m) exp(-1/(1-t^2)) → 0`

as `t` approaches either endpoint of `(-1,1)`. The same holds after an
affine rescaling of the interval.

## Human proof

Put `s=(1-t^2)^(-1)`, so `s→+∞` at either endpoint. The expression is
`s^m exp(-s)`, which tends to zero by repeated l'Hôpital reduction (or the
standard fact that exponential growth dominates every polynomial). Affine
rescaling changes only the positive constant in `s` and preserves the limit.

## Dependencies and smaller children

- the polynomial-times-exponential limit on `s→+∞`;
- the endpoint relation `1-t^2→0+`;
- affine change-of-variable arithmetic.

## Source correspondence and verification

This supplies the compressed “flat at the endpoints” argument in NPS
Section 6.1. No Lean check is appropriate until a smooth endpoint-jet API is
chosen for ENT.
