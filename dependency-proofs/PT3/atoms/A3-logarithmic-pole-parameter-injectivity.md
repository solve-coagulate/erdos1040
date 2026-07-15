---
id: "A3-logarithmic-pole-parameter-injectivity"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-logarithmic-pole-parameter-cancellation", "A3-logarithmic-pole-exp-period-interface"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3LogPoleParameterInjectivity.lean"
source: "Ransford §§2.5–2.6; selected half-open angular parametrization"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the angular injectivity statement after radius cancellation"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "factored the complex-exponential integer-period API from the unresolved half-open interval adapter"}, {"status": "proven", "date": "2026-07-15", "observation": "proved injectivity on the explicit half-open real interval and passed the canonical narrow check"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-pole-parameter-cancellation.md|A3-logarithmic-pole-parameter-cancellation]]
- [[dependency-proofs/PT3/atoms/A3-logarithmic-pole-exp-period-interface.md|A3-logarithmic-pole-exp-period-interface]]

<!-- atom-query:graph-dependencies:end -->



































# A3 Lean child: injectivity of the selected angular parametrization

## Statement

For the selected half-open period `I` (for example `[0, 2π)`),

```text
t₁ ∈ I, t₂ ∈ I, exp(i t₁) = exp(i t₂)  ⟹  t₁ = t₂.
```

## Recovered proof

Equality of the two complex exponentials implies that `t₁ - t₂` is an
integer multiple of `2π`. The half-open interval bounds the difference to
`(-2π, 2π)`, leaving only the zero multiple. The endpoint convention is
essential: a closed interval would represent the same point twice.

## Smaller children

- the complex exponential equality-to-integer-period lemma;
- the bounds on differences of two points in the chosen half-open interval;
- integer-period elimination by the strict interval bounds.

## Formal proof

The checked theorem `injective_half_open` proves the stated injectivity for
the explicit interval `[0, 2π)`, using the integer-period identity and strict
sign cases. The remaining PT3 obligation is only the adapter's choice and use
of this interval, not the injectivity argument itself.

Verification (canonical narrow check):

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3LogPoleParameterInjectivity.lean`
