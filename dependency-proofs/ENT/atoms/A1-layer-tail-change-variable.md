---
id: "A1-layer-tail-change-variable"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-finite-tail-substitution"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the substitution reducing the vertical-layer tail to an exponential-integral tail"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split the improper substitution into a finite-interval change-of-variables child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-finite-tail-substitution.md|A1-finite-tail-substitution]]

<!-- atom-query:graph-dependencies:end -->





















































# A1 source atom: double-exponential tail substitution

## Statement

`∫₀^∞ exp(-exp(x)/2) dx = ∫_{1/2}^∞ exp(-t)/t dt`.

## Human proof

Use `t=exp(x)/2`. Then `dt=t dx`, so `dx=dt/t`; the endpoints become
`1/2` and `+∞`.

## Dependencies and smaller children

- monotone `C¹` change of variables on finite truncations;
- passage to the improper limit;
- integrability of `exp(-t)/t` on `[1/2,∞)`.

## Source correspondence and verification

This makes explicit the substitution suppressed in NPS §6.1 after (6.5).
It is not a Lean atom because ENT has no planar transition-set or improper
integral interface for this source estimate.
