---
id: "A1-exp-negative-derivative"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: []
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated the derivative used for the finite exponential-tail antiderivative"}]
---

# A1 source atom: negative exponential derivative

## Statement

The derivative of `t ↦ -exp(-t)` is `t ↦ exp(-t)` on `ℝ`.

## Human proof

Apply the chain rule to `exp(-t)`, whose derivative is `-exp(-t)`, and then
apply the outer minus sign.

## Dependencies and source correspondence

This is the calculus child of `A1-finite-exponential-antiderivative`; the
finite-interval fundamental-theorem application remains separate. It is the
elementary step behind the exponential tail estimate after NPS (6.5).

No Lean check is appropriate while the selected ENT record has no improper
integral packaging.
