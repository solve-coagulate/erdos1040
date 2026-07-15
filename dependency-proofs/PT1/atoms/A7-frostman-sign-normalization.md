---
id: "A7-frostman-sign-normalization"
package: "PT1"
kind: "source"
status: "source-required"
depends_on: ["A7-equilibrium-measure-existence", "A6-capacity-invariance"]
source: "Saff 2010, Theorem 1.12; source kernel log(1/|z-w|) and Robin constant V_E"
history: [{"status": "source-required", "date": "2026-07-15", "observation": "isolated the q.e. Frostman equality on all H and its project sign/capacity translation"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT1/atoms/A7-equilibrium-measure-existence.md|A7-equilibrium-measure-existence]]
- [[dependency-proofs/PT1/atoms/A6-capacity-invariance.md|A6-capacity-invariance]]

<!-- atom-query:graph-dependencies:end -->



# A7 child: Frostman equality and convention translation

## Statement

For `H = filledHull K`, the source Frostman theorem gives
`U_source^(ω_H) = V_H` quasi-everywhere on all of `H`. Under
`U_project = -U_source` and `capacity(H) = exp(-V_H)`, this becomes
`U_project^(ω_H) = log(capacity(H))` q.e. on `H`, hence zero when the active
capacity is one.

## Source correspondence and proof obligation

Verify the exact quantifiers and q.e. convention in Theorem 1.12, including
that equality is on the complete filled hull. Preserve the general constant
until A6 capacity invariance and the capacity-one hypothesis are applied.
