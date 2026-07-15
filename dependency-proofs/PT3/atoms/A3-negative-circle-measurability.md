---
id: "A3-negative-circle-measurability"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-negative-circle-parametrization", "A3-negative-circle-composition-measurable", "A3-negative-circle-angular-lintegral-measurable"]
source: "Ransford §§2.5–2.6 local-integrability argument; dependency-proofs/PT3/atoms/A3-negative-circle-tonelli.md"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the measurable-composition prerequisite for the circle-to-area Tonelli bridge"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "linked continuity of the radial-circle parametrization as its first concrete child"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated measurable composition as a separate source child"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated measurability of the angular lower-integral marginal"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-negative-circle-parametrization.md|A3-negative-circle-parametrization]]
- [[dependency-proofs/PT3/atoms/A3-negative-circle-composition-measurable.md|A3-negative-circle-composition-measurable]]
- [[dependency-proofs/PT3/atoms/A3-negative-circle-angular-lintegral-measurable.md|A3-negative-circle-angular-lintegral-measurable]]

<!-- atom-query:graph-dependencies:end -->

















































# A3 child: measurable radial-circle pullback

## Statement

If `g : ℂ → ℝ≥0∞` is measurable, then for fixed center `c` the map

```text
(r, θ) ↦ g (c + r • exp(i θ))
```

is measurable on the radius-angle product space. Its angular lower integral
`r ↦ ∫⁻ θ, g (c + r • exp(i θ)) ∂circleMeasure` is measurable as well.

## Recovered proof step

The polar parametrization is continuous in `(r, θ)`, so composition with `g`
is measurable. The measurable-integral theorem for a nonnegative function then
provides measurability of the marginal in `r`. This is the prerequisite for
applying Tonelli and for inserting an almost-everywhere circle-mean bound under
the radius integral.

## Smaller children

- continuity/measurability of `(r, θ) ↦ c + r • exp(i θ)`; see
  [the parametrization child](A3-negative-circle-parametrization.md);
- the product-measurability composition lemma;
- [measurability of the angular lower-integral marginal](A3-negative-circle-angular-lintegral-measurable.md);
- measurability of an `ℝ≥0∞` integral over the angular variable.

## Dependencies

- measurable `g : ℂ → ℝ≥0∞`;
- the chosen circle parameter and angular measure.

## Status history

- 2026-07-15: `source-needed-for-decomposition` — recovered the radial-circle
  measurability prerequisite.

## Source correspondence

Ransford §§2.5–2.6 local-integrability argument, before its polar Tonelli step.

## Status

`source-needed-for-decomposition`: the repository has not selected a concrete
circle parameter space or polar-coordinate measure adapter for PT3.
