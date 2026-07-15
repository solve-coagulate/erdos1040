---
id: "A3-logarithmic-pole-mean-source"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-logarithmic-circle-mean-source"]
source: "Ransford §§2.5–2.6 logarithmic example; exact book theorem/page pending"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "separated the singular-center case from the general circle-mean formula"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-circle-mean-source.md|A3-logarithmic-circle-mean-source]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 child: pole case in the logarithmic mean inequality

## Statement

For `u_a = logNormE a`, every `R > 0` satisfies

```text
u_a(a) = ⊥ ≤ circleMeanEReal u_a a R = (Real.log R : EReal).
```

The circle mean is finite in both signed parts despite the single pole at the
center.

## Recovered proof step

The center value is `⊥` by definition. On the circle centered at `a`, every
point has distance `R`, except that the parametrization's angular endpoint
must be handled only up to measure zero, so the integrand is the constant
`log R` almost everywhere. Since `R > 0`, this is a finite EReal value and
both positive and negative circle integrals are finite on the probability
measure.

## Smaller children

- `‖circleMap a R t - a‖ = R` for positive `R`;
- a.e. equality of the piecewise witness to the constant `log R`;
- finite integral of a constant EReal function under a probability measure.

## Source correspondence

Ransford §§2.5–2.6, with the exact book theorem/page still pending.

## Status and source obligation

`source-needed-for-decomposition`: this records the pole-specific endpoint
argument that the general Jensen formula alone does not expose. No Lean proof
is claimed until the project’s signed-EReal circle-integral API is connected to
these a.e. equalities.
