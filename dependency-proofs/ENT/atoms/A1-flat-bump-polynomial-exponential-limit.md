---
id: "A1-flat-bump-polynomial-exponential-limit"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: []
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the scalar limit used to prove flatness of the standard bump"}]
---
# A1 source atom: polynomial times exponential at infinity

## Statement

For every integer `m ≥ 0`, `s^m exp(-s) → 0` as `s → +∞`.

## Human proof

Repeated l'Hôpital reduction of `s^m/exp(s)` lowers the polynomial degree
until the constant-over-exponential limit, which is zero. This is the scalar
fact that exponential growth dominates every fixed polynomial.

## Dependencies and smaller children

- `Real.exp` tends to infinity on the real half-line;
- quotient limits and the repeated derivative calculation.

## Source correspondence and verification

This is the scalar estimate compressed in NPS §6.1 when proving that the
standard flat bump has zero endpoint jets. No Lean check is appropriate yet:
ENT has no smooth-bump or endpoint-jet interface.
