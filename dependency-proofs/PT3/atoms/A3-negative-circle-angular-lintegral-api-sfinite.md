---
id: "A3-negative-circle-angular-lintegral-api-sfinite"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-negative-circle-product-measurable-space"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3NegativeCircleAngularLIntegralApiSFinite.lean"
source: "Mathlib MeasureTheory Measure.IsFiniteMeasure; selected PT3 angular measure convention"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated S-finiteness of the angular measure as the remaining hypothesis for the product-lintegral marginal"}, {"status": "needs-check", "date": "2026-07-15", "observation": "translated the finite-measure-to-S-finite child into a standalone Lean atom; narrow verification pending"}, {"status": "proven", "date": "2026-07-15", "observation": "canonical narrow check passed with ./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3NegativeCircleAngularLIntegralApiSFinite.lean"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-negative-circle-product-measurable-space.md|A3-negative-circle-product-measurable-space]]

<!-- atom-query:graph-dependencies:end -->
























# A3 source child: S-finiteness of the angular measure

## Statement

The angular measure used for the PT3 circle parametrization is S-finite, so it
can be supplied to `Measurable.lintegral_prod_right` as the second measure.
If the convention is a normalized finite circle measure, this follows from
`IsFiniteMeasure.sFinite`; if it is a restriction of Lebesgue measure to a
bounded angular interval, it follows from local finiteness and finite total
mass.

## Recovered proof

First identify the selected angular measure with its concrete definition.
Then discharge `SFinite ν` from the finite-measure instance (or explicitly
cover the interval by one finite-measure set). This proof is independent of
the integrand and of its lower-integral value; it only supplies the measure
class hypothesis required by the marginal measurability theorem.

## Smaller children

- state the exact angular measure and its measurable space;
- prove finite total mass or provide the bounded-interval S-finite cover;
- register the resulting `SFinite ν` adapter for the product-lintegral API.

## Status and Lean boundary

The concrete angular measure remains an adapter obligation. The generic
finite-measure-to-S-finite implication is now formalized independently of that
choice.

Verification (canonical narrow check):

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3NegativeCircleAngularLIntegralApiSFinite.lean`

## Source correspondence

Mathlib `MeasureTheory.Measure.IsFiniteMeasure`; the selected PT3 angular
measure convention for the polar-coordinate product integral.
