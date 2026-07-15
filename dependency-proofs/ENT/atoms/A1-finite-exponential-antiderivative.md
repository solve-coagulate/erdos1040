---
id: "A1-finite-exponential-antiderivative"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-exp-negative-derivative"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated the finite-interval antiderivative identity for the exponential tail"}, {"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "decomposed the finite-interval identity into the negative-exponential derivative child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-exp-negative-derivative.md|A1-exp-negative-derivative]]

<!-- atom-query:graph-dependencies:end -->



















































# A1 source atom: finite exponential-tail identity

## Statement

For `R ≥ 1/2`, `∫_{1/2}^R exp(-t) dt = exp(-1/2) - exp(-R)`.

## Human proof

The function `exp(-t)` is continuous. `A1-exp-negative-derivative` supplies
the antiderivative `-exp(-t)`, so the fundamental theorem of calculus gives
the identity.

## Source correspondence and verification

This is the finite-truncation child of the exponential tail estimate used
after NPS (6.5). No Lean check is appropriate while ENT has no selected
improper-integral interface.
