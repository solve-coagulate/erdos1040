---
id: "A3-logarithmic-pole-exp-period-difference-bounds"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-logarithmic-pole-exp-period-interval"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3LogPoleExpPeriodDifferenceBounds.lean"
source: "Real interval arithmetic; Real.pi_pos"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the strict angular difference bounds used to eliminate exponential periods"}, {"status": "needs-check", "date": "2026-07-15", "observation": "translated the interval-arithmetic child into a standalone Lean atom; narrow verification pending"}, {"status": "proven", "date": "2026-07-15", "observation": "canonical narrow check passed with ./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3LogPoleExpPeriodDifferenceBounds.lean"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-pole-exp-period-interval.md|A3-logarithmic-pole-exp-period-interval]]

<!-- atom-query:graph-dependencies:end -->
























# A3 source child: strict bounds on a half-open angular difference

## Statement

If `0 ≤ t₁`, `t₁ < 2 * π`, `0 ≤ t₂`, and `t₂ < 2 * π`, with `0 < π`, then
`-2 * π < t₁ - t₂` and `t₁ - t₂ < 2 * π`.

## Recovered proof

For the upper bound, combine `t₁ < 2π` with `0 ≤ t₂`, so subtracting `t₂`
can only decrease the left side. For the lower bound, combine `t₂ < 2π`
with `0 ≤ t₁`, then negate/rearrange. Strictness comes from the half-open
upper bounds and is exactly what rules out a nonzero integer multiple of
`2π`.

## Smaller children

- prove the upper difference inequality by `linarith` after establishing
  `0 ≤ t₂`;
- prove the lower difference inequality by the symmetric argument;
- use `Real.pi_pos` to show `2 * π ≠ 0` in the period cancellation.

## Status and Lean boundary

The interval convention is still an adapter obligation, but the generic strict
difference inequalities are now formalized independently of that interface.

Verification (canonical narrow check):

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3LogPoleExpPeriodDifferenceBounds.lean`

## Source correspondence

Real interval arithmetic and `Real.pi_pos`; the exponential-period injectivity
step in the PT3 logarithmic singleton argument.
