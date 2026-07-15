---
id: "A3-logarithmic-circle-mean-source"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-logarithmic-witness-endpoints", "A3-logarithmic-circle-jensen"]
source: "Ransford §§2.5–2.6 logarithmic example; exact book theorem/page pending"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the circle-mean identity required for the logarithmic witness"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split the identity into Jensen/exterior formula and endpoint-a.e. conversion"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-witness-endpoints.md|A3-logarithmic-witness-endpoints]]
- [[dependency-proofs/PT3/atoms/A3-logarithmic-circle-jensen.md|A3-logarithmic-circle-jensen]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 child: circle mean of the logarithmic witness

## Statement

For `u_a(z) = logNormE a z`, `R > 0`, and `d = ‖c-a‖`, the normalized circle
mean satisfies the finite identity

```text
mean_{|z-c|=R} u_a(z) = log (max R d).
```

The right side is interpreted as an ordinary real value. Consequently
`u_a(c) ≤ mean u_a(c,R)`, including the pole case `c = a`.

## Recovered proof step

Translate and rotate so the circle integral is the mean of
`log ‖R exp(i t) - (a-c)‖`. Jensen's circle formula gives `log R` when
`‖a-c‖ ≤ R`, and the exterior harmonic expansion gives `log ‖a-c‖` when
`‖a-c‖ ≥ R`; the boundary values agree. The explicit `-∞` value at the pole
is measure-zero and does not alter the signed extended-real integral.

## Smaller children

- Fourier/Jensen identity for the real logarithm on a circle;
- nullity of one angular point under the normalized circle measure;
- translation/rotation invariance of the circle parametrization;
- endpoint-safe conversion from the piecewise `logNormE` to the finite real
  integrand almost everywhere.

## Source correspondence

Ransford §§2.5–2.6, with the exact book theorem/page still pending.

## Status and source obligation

`source-needed-for-decomposition`: the repository has no archived exact
Ransford statement or local proof of this circle formula. The formula is the
precise analytic leaf needed to prove the mean-value clause for
`logNormE`; it is not being treated as a completed subharmonicity theorem.
