---
id: "A3-logarithmic-circle-pole-null"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-logarithmic-witness-endpoints", "A3-finite-angle-set-lebesgue-null", "A3-logarithmic-circle-pole-uniqueness", "A3-logarithmic-circle-pole-pushforward-null"]
source: "Ransford §§2.5–2.6; normalizedCircleMeasure"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the one-parameter exceptional-pole nullity needed to replace logNormE by the ordinary logarithm a.e."}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "added the checked finite-angle-set Lebesgue-null child; the circle parametrization and at-most-one-angle step remain"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered pole-parameter uniqueness as a separate geometric child"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the normalized-circle pushforward transfer as a distinct adapter obligation"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-witness-endpoints.md|A3-logarithmic-witness-endpoints]]
- [[dependency-proofs/PT3/atoms/A3-finite-angle-set-lebesgue-null.md|A3-finite-angle-set-lebesgue-null]]
- [[dependency-proofs/PT3/atoms/A3-logarithmic-circle-pole-uniqueness.md|A3-logarithmic-circle-pole-uniqueness]]
- [[dependency-proofs/PT3/atoms/A3-logarithmic-circle-pole-pushforward-null.md|A3-logarithmic-circle-pole-pushforward-null]]

<!-- atom-query:graph-dependencies:end -->

















































# A3 child: a circle has at most one logarithmic pole parameter

## Statement

For fixed `a c : ℂ` and `R > 0`, the set of angular parameters `t` for which
`c + R * exp(i t) = a` has at most one point modulo `2π`, and therefore has
zero Lebesgue measure on the parameter interval `(0, 2π]`.

## Recovered proof step

Equality of two parametrized points gives equality of their unit complex
directions after subtracting `c` and dividing by `R`. A unit direction has a
unique angle modulo `2π`; restricting to a half-open period leaves at most one
representative. Finite sets are null for interval Lebesgue measure. The
pushforward definition of `normalizedCircleMeasure` then transfers this
exceptional-set statement to the circle integral.

## Smaller children

- injectivity of `t ↦ exp(i t)` on a chosen half-open period;
- nullity of finite subsets of the interval;
- [normalized-circle pushforward transfer](A3-logarithmic-circle-pole-pushforward-null.md);
- the preimage/pushforward relation for `normalizedCircleMeasure`.

## Dependencies

- `A3-logarithmic-witness-endpoints`;
- `A3-finite-angle-set-lebesgue-null`;
- the chosen circle parametrization and restricted interval measure.

## Source correspondence

This is the exceptional-parameter step in the logarithmic circle calculation
from Ransford §§2.5–2.6.

## Status

`source-needed-for-decomposition`: the project has not yet selected the exact
periodic-angle lemma and pushforward null-set interface.
