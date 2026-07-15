---
id: "A3-negative-circle-angular-lintegral-api"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-negative-circle-composition-measurable", "A3-negative-circle-product-measurable-space", "A3-negative-circle-angular-lintegral-api-sfinite", "A3-negative-circle-angular-lintegral-api-measurable-marginal"]
source: "Mathlib MeasureTheory.Measure.Prod.Measurable.lintegral_prod_right"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "identified the exact product-space measurable-lintegral theorem while the angular circle-measure convention remains unresolved"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split angular-measure S-finiteness from the product-lintegral marginal theorem"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "factored the exact marginal-measurability contract into A3-negative-circle-angular-lintegral-api-measurable-marginal"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-negative-circle-composition-measurable.md|A3-negative-circle-composition-measurable]]
- [[dependency-proofs/PT3/atoms/A3-negative-circle-product-measurable-space.md|A3-negative-circle-product-measurable-space]]
- [[dependency-proofs/PT3/atoms/A3-negative-circle-angular-lintegral-api-sfinite.md|A3-negative-circle-angular-lintegral-api-sfinite]]
- [[dependency-proofs/PT3/atoms/A3-negative-circle-angular-lintegral-api-measurable-marginal.md|A3-negative-circle-angular-lintegral-api-measurable-marginal]]

<!-- atom-query:graph-dependencies:end -->



























# A3 source child: product-space angular lower integral

## Statement

Let `F : ℝ → ℝ → ℝ≥0∞` be measurable, and let `ν` be an S-finite measure on
the angular copy of `ℝ`. Then

```text
r ↦ ∫⁻ θ, F r θ ∂ν
```

is measurable. In Mathlib this is the specialization of
`Measurable.lintegral_prod_right` to the product measurable space.

## Recovered proof step

The composition child supplies measurability of
`(r, θ) ↦ g (c + r • exp (i θ))`. Apply
`Measurable.lintegral_prod_right` with the angular measure as the second
measure. The theorem requires only S-finiteness of that angular measure; it
does not require integrability or a finite value of the lower integral.

## Remaining adapter children

- identify the repository’s selected angular measure with the measure used by
  the circle parametrization;
- prove S-finiteness of that measure;
- rewrite the parametrization’s scalar/multiplication convention into the
  product-function form accepted by the theorem.

## Status and Lean boundary

`source-needed-for-decomposition`: the Mathlib API step is recovered, but the
circle-measure and parameterization adapters are intentionally not asserted.
No Lean file is attached because the unresolved convention is part of the
statement’s data.

## Source correspondence

Mathlib `MeasureTheory.Measure.Prod`, theorem
`Measurable.lintegral_prod_right`; used for the Tonelli measurability step in
Ransford §§2.5–2.6.
