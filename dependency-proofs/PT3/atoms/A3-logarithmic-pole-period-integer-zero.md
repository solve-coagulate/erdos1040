---
id: "A3-logarithmic-pole-period-integer-zero"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-logarithmic-pole-interval-difference-bounds"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3LogPolePeriodCancellation.lean"
source: "Exponential period equation; positivity of the fundamental half-period"
history: [{"status": "proven", "date": "2026-07-15", "observation": "isolated integer-period elimination from strict interval bounds; canonical narrow check passed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-pole-interval-difference-bounds.md|A3-logarithmic-pole-interval-difference-bounds]]

<!-- atom-query:graph-dependencies:end -->















# A3 Lean atom: a nonzero exponential period cannot fit in the interval

## Statement

For `p > 0`, if `a - b = n(2p)` and `-2p < a-b < 2p`, with `n : ℤ`, then
`n = 0`.

## Proof

Split on the sign of the nonzero integer `n`. After coercion to `ℝ`, either
the period is at most `-2p` or at least `2p`, contradicting one of the strict
interval bounds.

## Verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3LogPolePeriodCancellation.lean`
