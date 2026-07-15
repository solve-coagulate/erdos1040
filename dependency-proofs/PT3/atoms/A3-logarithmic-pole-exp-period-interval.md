---
id: "A3-logarithmic-pole-exp-period-interval"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-logarithmic-pole-parameter-cancellation", "A3-logarithmic-pole-exp-period-sign"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3LogPoleExpPeriodInterval.lean"
source: "Mathlib Analysis.Complex.CoveringMap.exp_eq_exp_iff_exists_int; Real.pi_pos"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "fixed the half-open angular interval and isolated the integer-period elimination obligation"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split strict difference bounds from integer sign-splitting and period cancellation"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recorded integer sign elimination as A3-logarithmic-pole-exp-period-sign"}, {"status": "proven", "date": "2026-07-15", "observation": "proved half-open exponential injectivity with explicit integer sign cases and passed the canonical narrow check"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-pole-parameter-cancellation.md|A3-logarithmic-pole-parameter-cancellation]]
- [[dependency-proofs/PT3/atoms/A3-logarithmic-pole-exp-period-sign.md|A3-logarithmic-pole-exp-period-sign]]

<!-- atom-query:graph-dependencies:end -->



























# A3 Lean child: eliminate nonzero exponential periods on a fundamental interval

## Statement

For `t₁,t₂ ∈ [0, 2π)`, if
`exp ((t₁ : ℂ) * I) = exp ((t₂ : ℂ) * I)`, then `t₁ = t₂`.

## Recovered proof step

The exponential equality theorem gives an integer `n` with
`t₁ - t₂ = n * (2 * π)`. The half-open interval gives
`-2π < t₁ - t₂ < 2π`, so `n` cannot be positive or negative; hence `n = 0`
and the angles agree. The strict endpoint convention is essential: a closed
interval would retain the duplicate angles `0` and `2π`.

## Smaller children

- the two strict difference bounds from membership in `[0,2π)`;
- sign splitting on the integer period `n`;
- positivity of `Real.pi` and cancellation of the nonzero factor `2π`.

## Formal proof

The checked theorem `exp_injective_half_open` extracts the integer period from
`Complex.exp_eq_exp_iff_exists_int` and rules out its positive and negative
cases using the strict half-open bounds and `Real.pi_pos`. It is deliberately
stated independently of the unresolved PT3 circle adapter.

Verification (canonical narrow check):

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3LogPoleExpPeriodInterval.lean`

## Source correspondence

This is the injectivity substep for the logarithmic singleton witness, using
Mathlib's exponential-period theorem and the standard fundamental angular
interval.
