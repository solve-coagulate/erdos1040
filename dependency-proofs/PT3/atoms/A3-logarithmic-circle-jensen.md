---
id: "A3-logarithmic-circle-jensen"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-logarithmic-witness-endpoints", "A3-logarithmic-circle-normalization"]
source: "dependency-proofs/PT3/atoms/A3-logarithmic-circle-mean-source.md"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the Jensen/exterior-harmonic identity behind the logarithmic witness mean"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the inside/outside Jensen cases and isolated the pole, rotation, and boundary children"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "linked the new translation-and-rotation normalization child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-witness-endpoints.md|A3-logarithmic-witness-endpoints]]
- [[dependency-proofs/PT3/atoms/A3-logarithmic-circle-normalization.md|A3-logarithmic-circle-normalization]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 child: logarithmic circle mean formula

## Statement

For `d = ‖a-c‖` and `R > 0`, the normalized circle mean of
`z ↦ log ‖z-a‖` on the circle centered at `c` with radius `R` is
`log (max R d)`. The pole value is `-∞` at one angular point only and does
not change the integral.

## Recovered proof step

Translate by `c` and rotate so that `a-c=d≥0` is real. On the circle
`z=R exp(iθ)`, Jensen's formula for the zero of `R exp(iθ)-d` gives
`(2π)⁻¹ ∫ log ‖R exp(iθ)-d‖ dθ = log R` when `d≤R`. When `d≥R`, factor
`R exp(iθ)-d = -d(1-(R/d)exp(iθ))` and use the zero-mean harmonic expansion
of `log ‖1-q exp(iθ)‖` for `|q|≤1` to get `log d`. Thus the result is
`log (max R d)`, with equality at `d=R`. If `d=R`, the pole is one angular
point; singleton nullity allows the extended-real value `-∞` there to be
handled a.e. and never replaced by a pointwise convention such as `log 0=0`.

## Dependencies

- `A3-logarithmic-witness-endpoints`;
- Jensen's circle formula and its exterior counterpart;
- nullity of a singleton for normalized circle measure.
- translation and rotation invariance of the circle measure;
- `A3-logarithmic-circle-normalization` for the translation-and-rotation
  reduction;
- the two Jensen/exterior harmonic identities, including the shared boundary
  case `d = R`;
- the a.e. treatment of the one-point pole.

## Source correspondence

This is the analytic formula isolated from `A3-logarithmic-circle-mean-source`;
the exact external theorem citation remains pending.

## Status

`source-needed-for-decomposition`: the exact source theorem and project
circle-integral interface are still pending.
