---
id: "A3-logarithmic-pole-exp-period-sign"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-logarithmic-pole-parameter-cancellation"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3LogPoleExpPeriodSign.lean"
source: "Mathlib Analysis.Complex.CoveringMap.exp_eq_exp_iff_exists_int; Real.pi_pos"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated integer sign splitting from the half-open angular difference bounds"}, {"status": "proven", "date": "2026-07-15", "observation": "worker reported a passing canonical narrow check"}, {"status": "needs-check", "date": "2026-07-15", "observation": "independent narrow verification found Real.pi coercion and integer nonzeroness type mismatches"}, {"status": "proven", "date": "2026-07-15", "observation": "corrected the period scale to Real.pi and proved integer nonzeroness from angle inequality; canonical narrow check passed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-pole-parameter-cancellation.md|A3-logarithmic-pole-parameter-cancellation]]

<!-- atom-query:graph-dependencies:end -->














# A3 Lean child: eliminate the integer period by sign

## Statement

If `θ₁, θ₂ ∈ [0, 2 Real.pi)` and `exp(i θ₁) = exp(i θ₂)`, then the covering-map
identity gives `θ₁ - θ₂ = 2π n` for some integer `n`; the strict bounds
`-2π < θ₁ - θ₂ < 2π` force `n = 0`, hence `θ₁ = θ₂`.

## Recovered step

Use `exp_eq_exp_iff_exists_int` to obtain the integer period. Split on the sign
of `n`. Positivity of `π` makes a nonzero positive period at least `2π` and a
nonzero negative period at most `-2π`, contradicting the strict difference
bounds. The zero case gives equality directly.

## Smaller children

- integer trichotomy/sign cases;
- multiplication inequalities for `2 * π * n`;
- strict angular difference bounds on the half-open interval.

## Formal proof

The checked theorem `exp_period_sign` extracts the integer period from
`Complex.exp_eq_exp_iff_exists_int`, takes imaginary parts to obtain the real
period equation, and splits the nonzero integer into positive and negative
cases. Each case contradicts the strict half-open angular difference bounds.

Verification (canonical narrow check):

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3LogPoleExpPeriodSign.lean`
