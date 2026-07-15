---
id: "A3-negative-circle-angular-lintegral-api-measurable-marginal"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-negative-circle-composition-measurable", "A3-negative-circle-angular-lintegral-api-sfinite"]
source: "Mathlib MeasureTheory.Measure.Prod.Measurable.lintegral_prod_right"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the exact marginal-measurability contract separately from the circle parameterization adapter"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "fixed the theorem boundary as Measurable.lintegral_prod_right on a product function F : ℝ × ℝ → ℝ≥0∞ with SFinite angular second measure; no finiteness of the marginal is assumed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-negative-circle-composition-measurable.md|A3-negative-circle-composition-measurable]]
- [[dependency-proofs/PT3/atoms/A3-negative-circle-angular-lintegral-api-sfinite.md|A3-negative-circle-angular-lintegral-api-sfinite]]

<!-- atom-query:graph-dependencies:end -->

















# A3 source child: measurable angular lower-integral marginal

## Statement

For measurable `F : ℝ × ℝ → ℝ≥0∞` and an S-finite angular measure `ν`, the
function

```text
r ↦ ∫⁻ θ, F (r, θ) ∂ν
```

is measurable. This is the exact `Measurable.lintegral_prod_right` contract
needed after the circle-composition measurability step.

## Recovered proof step

Treat `F` as a measurable function on the product measurable space. Apply the
product right-marginal lower-integral theorem with the second measure `ν`;
its only measure-side hypothesis is `SFinite ν`. The theorem yields
measurability of the first-coordinate marginal without asserting that the
lower integral is finite.

## Remaining adapter obligation

The PT3 source layer still has to identify its angular parameter measure and
rewrite the circle parametrization into the product-function form. Those are
separate from this Mathlib API contract, so no Lean file is attached yet.

## Exact source decomposition

The parent must provide a measurable `F` on the product measurable space and
an instance or hypothesis `SFinite ν`. The child then applies
`Measurable.lintegral_prod_right` with `μ := volume` (or the selected radial
measure) and `ν` as the angular second measure, yielding measurability of
`fun r => ∫⁻ θ, F (r, θ) ∂ν`. The remaining children are therefore exactly:

- identify the radial and angular measurable spaces;
- prove measurability of the paired circle integrand;
- discharge `SFinite ν` from the selected angular-measure adapter.

## Verification status

`source-needed-for-decomposition`: exact theorem contract recovered; the
selected PT3 parameter-space convention remains unresolved.

## Source correspondence

Mathlib product lower-integral marginal measurability API; the angular
parameter step in the PT3 local-integrability argument.
