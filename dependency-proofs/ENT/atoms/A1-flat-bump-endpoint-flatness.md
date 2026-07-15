---
id: "A1-flat-bump-endpoint-flatness"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-flat-bump-polynomial-exponential-limit"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the endpoint-jet argument for the standard flat bump"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-flat-bump-polynomial-exponential-limit.md|A1-flat-bump-polynomial-exponential-limit]]

<!-- atom-query:graph-dependencies:end -->

























































# A1 source atom: flatness of the standard bump

## Statement

Let `q(t)=exp(-1/(1-t^2))` on `|t|<1` and `q(t)=0` otherwise. Every
one-sided derivative of `q` tends to zero at `t=±1`; hence the zero extension
is smooth and flat at both endpoints.

## Human proof

Each derivative on `(-1,1)` is a finite sum of terms
`P_m(t)(1-t^2)^(-m) exp(-1/(1-t^2))`, with `P_m` bounded near the endpoints.
Set `s=(1-t^2)^(-1)`. The preceding polynomial-times-exponential limit
makes every term tend to zero as `s→∞`, so all endpoint jets match the zero
extension.

## Dependencies and smaller children

- `A1-flat-bump-polynomial-exponential-limit`;
- induction on derivative order and the chain/product rules;
- `1-t^2→0+` at each endpoint.

## Source correspondence and verification

This recovers the flatness step used to integrate the bump into the
horizontal cutoff in NPS §6.1. No Lean check is appropriate until the
repository chooses a smooth real-function and endpoint-jet interface.
