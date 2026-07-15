---
id: "A1-finite-tail-substitution"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: []
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated the finite-truncation substitution for the double-exponential tail"}]
---

# A1 source atom: finite double-exponential substitution

## Statement

For `R ≥ 0`, the substitution `t=exp(x)/2` maps `[0,R]` to
`[1/2,exp(R)/2]` and gives
`∫₀^R exp(-exp(x)/2) dx = ∫_{1/2}^{exp(R)/2} exp(-t)/t dt`.

## Human proof

The map is continuously differentiable and strictly increasing, with
`dt=(exp(x)/2)dx=t dx`. Its endpoint values are `1/2` and `exp(R)/2`.
The standard one-dimensional change-of-variables theorem on the finite
interval yields the identity.

## Source correspondence and verification

This is the finite version of the substitution compressed in the vertical
layer estimate after NPS (6.5). No Lean check is appropriate before ENT
selects an improper-integral/change-of-variables interface.
