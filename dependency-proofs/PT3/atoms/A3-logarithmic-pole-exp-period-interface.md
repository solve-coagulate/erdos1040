---
id: "A3-logarithmic-pole-exp-period-interface"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-logarithmic-pole-parameter-cancellation", "A3-logarithmic-pole-exp-period-interval"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3LogPoleExpPeriodInterface.lean"
source: "Mathlib Analysis.Complex.CoveringMap.exp_eq_exp_iff_exists_int"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "identified the complex-exponential integer-period theorem needed for angular injectivity; interval convention remains to be fixed"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "linked the half-open interval period-elimination child without treating the interval convention as already available"}, {"status": "proven", "date": "2026-07-15", "observation": "proved the real integer-period interface by taking imaginary parts of Mathlib's exponential identity and passed the canonical narrow check"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-pole-parameter-cancellation.md|A3-logarithmic-pole-parameter-cancellation]]
- [[dependency-proofs/PT3/atoms/A3-logarithmic-pole-exp-period-interval.md|A3-logarithmic-pole-exp-period-interval]]

<!-- atom-query:graph-dependencies:end -->



























# A3 Lean child: exponential equality and integer periods

## Statement

For real angles `t₁,t₂`, equality of the complex exponentials in the selected
circle parametrization must be converted into an integer-period equation:

```text
Complex.exp ((t₁ : ℂ) * I) = Complex.exp ((t₂ : ℂ) * I)
  ⟹ ∃ n : ℤ, t₁ - t₂ = n * (2 * π).
```

Mathlib’s `exp_eq_exp_iff_exists_int` is the source API for this conversion,
after rewriting the two exponents into the form expected by that theorem.

## Recovered proof step

The cancellation child removes the common center and the positive radius. The
periodicity theorem then says that the two remaining angles differ by an
integer multiple of one full turn. To conclude equality of angles, the
selected parameter interval must be half-open with length `2π`; its strict
difference bounds rule out every nonzero integer.

## Smaller children

- choose and document the half-open angular interval;
- prove the interval difference bounds;
- rewrite the Mathlib integer-period equation into the real-angle form above;
- eliminate nonzero integers using `Real.pi_pos`.

## Formal proof

The checked theorem `exists_int_period` applies
`Complex.exp_eq_exp_iff_exists_int` and takes imaginary parts to obtain the
real-angle period equation. It does not assume or close the unresolved
parameter-interval convention.

Verification (canonical narrow check):

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3LogPoleExpPeriodInterface.lean`

## Source correspondence

Mathlib `Analysis.Complex.CoveringMap`; this is the angular injectivity step in
the logarithmic singleton witness from Ransford §§2.5–2.6.
