---
id: "A3-negative-circle-composition-measurable"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-negative-circle-parametrization", "A3-negative-circle-product-measurable-space"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3NegativeCircleCompositionMeasurable.lean"
source: "Ransford §§2.5–2.6 local-integrability argument"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated measurable composition before the polar Tonelli step"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "decomposed the composition step by fixing the product-space/restriction interface"}, {"status": "proven", "date": "2026-07-15", "observation": "composed any measurable integrand with the exponential circle parametrization; canonical narrow check passed"}, {"status": "needs-check", "date": "2026-07-15", "observation": "independent narrow verification found a parser error in the standalone Lean file; promotion is not currently valid"}, {"status": "proven", "date": "2026-07-15", "observation": "opened the ENNReal scope required by the type annotation; canonical narrow check passed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-negative-circle-parametrization.md|A3-negative-circle-parametrization]]
- [[dependency-proofs/PT3/atoms/A3-negative-circle-product-measurable-space.md|A3-negative-circle-product-measurable-space]]

<!-- atom-query:graph-dependencies:end -->






































# A3 source child: composition with the radial-circle map

## Statement

If `g : ℂ → ℝ≥0∞` is measurable and the radial-circle map
`p (r, θ) = c + r • exp(i θ)` is measurable, then `g ∘ p` is measurable on the
radius-angle product space.

## Recovered proof step

This is direct measurable composition. The existing parametrization child
supplies continuity, hence measurability, of `p`; composing it with `g` gives
the nonnegative measurable integrand needed by Tonelli. No integrability or
circle-mean estimate is included in this child.

## Smaller children

- measurable-space structure on the radius-angle product;
- `A3-negative-circle-product-measurable-space` for the selected product and
  restriction interface;
- continuity implies measurability for the selected complex scalar action;
- measurable composition.

## Status and verification

`proven`: composition on the full product parameter space is established. Any
later restriction to a radial-angle domain remains a separate adapter step. The
standalone file now parses with its required `ENNReal` scope.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3NegativeCircleCompositionMeasurable.lean`

## Source correspondence

Ransford §§2.5–2.6; the local-integrability argument in the PT3 source proof.
