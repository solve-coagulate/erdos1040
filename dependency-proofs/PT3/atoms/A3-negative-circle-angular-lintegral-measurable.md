---
id: "A3-negative-circle-angular-lintegral-measurable"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-negative-circle-composition-measurable", "A3-negative-circle-angular-lintegral-api"]
source: "Ransford §§2.5–2.6 local-integrability argument; Tonelli measurable-marginal theorem"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated measurability of the angular lower-integral marginal"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "factored the Mathlib product-space measurable-lintegral API into a separate adapter child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-negative-circle-composition-measurable.md|A3-negative-circle-composition-measurable]]
- [[dependency-proofs/PT3/atoms/A3-negative-circle-angular-lintegral-api.md|A3-negative-circle-angular-lintegral-api]]

<!-- atom-query:graph-dependencies:end -->



































# A3 source child: angular lower-integral marginal

## Statement

For measurable `g : ℂ → ℝ≥0∞`, define

```text
h r = ∫⁻ θ, g (c + r • exp(i θ)) ∂circleMeasure.
```

Then `h : ℝ → ℝ≥0∞` is measurable on the selected radius interval.

## Recovered proof

The radial-circle pullback is product-measurable by the composition child.
Apply the measurable-lintegral theorem to integrate that nonnegative function
over the angular coordinate. Restriction to the radius interval is obtained
by composing with its measurable indicator or by restricting the domain,
according to the chosen Tonelli adapter.

## Smaller children

- the exact measurable-lintegral theorem for the angular measure;
- [[dependency-proofs/PT3/atoms/A3-negative-circle-angular-lintegral-api.md|the product-space measurable-lintegral API child]];
- measurability of the radius restriction;
- agreement between the selected circle measure and the angular parameter
  measure.

## Status and source obligation

`source-needed-for-decomposition`: the project has not selected the concrete
product measure and measurable-lintegral API for its circle convention.
