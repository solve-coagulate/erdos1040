---
id: "A3-negative-circle-parametrization"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
source: "formalization/Formalization/EHP/Dependencies/PT3SubharmonicCore.lean; A3-negative-circle-measurability"
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3NegativeCircleParametrization.lean"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered continuity of the radius-angle circle parametrization as the first measurability child"}, {"status": "proven", "date": "2026-07-15", "observation": "focused check succeeded with ./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3NegativeCircleParametrization.lean"}]
---
# A3 child: continuity of the radial-circle parametrization

## Statement

For fixed `c : ℂ`, the map
`(r, θ) ↦ c + r • Complex.exp (θ * Complex.I)` from the radius-angle product
space to `ℂ` is continuous, hence measurable.

## Recovered proof step

Scalar multiplication, addition, and the complex exponential are continuous;
their composition gives the polar parametrization. Composing this map with a
measurable nonnegative integrand yields the product-measurable pullback needed
for Tonelli.

## Smaller children

- continuity of the real-to-complex exponential path;
- continuity of scalar multiplication with a real radius;
- product-space composition and measurability.

## Dependencies

- the selected radius-angle parameter space;
- the measurable integrand supplied by
  `A3-negative-circle-measurability`.

## Source correspondence

This is the continuity premise for the polar-coordinate/Tonelli argument in
the local-integrability proof from Ransford §§2.5–2.6.

## Status

`proven`: the radius-angle parametrization is continuous, hence measurable.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3NegativeCircleParametrization.lean`
