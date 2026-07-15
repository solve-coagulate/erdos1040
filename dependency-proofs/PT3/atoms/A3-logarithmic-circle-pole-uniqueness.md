---
id: "A3-logarithmic-circle-pole-uniqueness"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-logarithmic-witness-endpoints", "A3-logarithmic-pole-parameter-cancellation", "A3-logarithmic-pole-parameter-injectivity"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3LogPoleParameterUniqueness.lean"
source: "Ransford §§2.5–2.6; normalizedCircleMeasure parametrization"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the geometric at-most-one-pole-parameter step"}, {"status": "proven", "date": "2026-07-15", "observation": "proved at-most-one pole parameter on the explicit half-open interval after positive-radius cancellation and passed the canonical narrow check"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-witness-endpoints.md|A3-logarithmic-witness-endpoints]]
- [[dependency-proofs/PT3/atoms/A3-logarithmic-pole-parameter-cancellation.md|A3-logarithmic-pole-parameter-cancellation]]
- [[dependency-proofs/PT3/atoms/A3-logarithmic-pole-parameter-injectivity.md|A3-logarithmic-pole-parameter-injectivity]]

<!-- atom-query:graph-dependencies:end -->






































# A3 Lean child: uniqueness of a pole parameter

## Statement

For `R > 0`, the equation `c + R • exp(i t) = a` has at most one solution in a
chosen half-open angular period, after identifying the selected circle
parametrization.

## Recovered proof step

Subtract `c` and divide by the nonzero real radius `R`. Any two solutions then
give the same unit complex number `exp(i t)`. Injectivity of the exponential
parametrization on the chosen half-open period identifies the parameters.
Thus the pole preimage is finite and has zero Lebesgue measure; the existing
finite-set-null child supplies the measure conclusion once the pushforward
circle convention is fixed.

## Smaller children

- nonzero-radius cancellation in `ℂ`;
- [radius cancellation child](A3-logarithmic-pole-parameter-cancellation.md);
- injectivity of the selected half-open-period exponential map;
- [half-open-period injectivity child](A3-logarithmic-pole-parameter-injectivity.md);
- transfer from parameter nullity to normalized circle measure.

## Formal proof

The checked theorem `unique_parameter` proves the algebraic/geometric core for
the explicit interval `[0, 2π)`: subtract the common center, cancel the
positive radius, and apply the integer-period sign argument. The normalized
circle-measure pushforward and finite-set-null transfer remain outside this
atom.

Verification (canonical narrow check):

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3LogPoleParameterUniqueness.lean`

## Source correspondence

Ransford §§2.5–2.6; the normalized-circle-measure parametrization used by the
PT3 logarithmic singleton argument.
