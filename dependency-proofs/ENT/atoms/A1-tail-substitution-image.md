---
id: "A1-tail-substitution-image"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-finite-tail-substitution"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the endpoint and image interval in the double-exponential tail substitution"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-finite-tail-substitution.md|A1-finite-tail-substitution]]

<!-- atom-query:graph-dependencies:end -->




















































# A1 source atom: tail substitution image

## Statement

Under `t = exp(x)/2`, the half-line `x ∈ [0,∞)` maps monotonically onto
`t ∈ [1/2,∞)`, with `dx = dt/t`.

## Human proof

The map `x ↦ exp(x)/2` is continuous and strictly increasing, takes `0` to
`1/2`, and tends to infinity. Its inverse is `x = log(2t)`, whose derivative
is `1/t`. Thus the change-of-variables formula has exactly the stated image
and differential.

## Source correspondence and verification

This is the endpoint bookkeeping needed in the one-dimensional decay estimate
after NPS (6.5), Section 6.1, p. 26. No Lean check is claimed because the
current ENT package has not fixed its real integration/change-of-variables
interface.
