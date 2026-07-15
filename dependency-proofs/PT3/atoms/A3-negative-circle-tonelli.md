---
id: "A3-negative-circle-tonelli"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-negative-circle-measurability"]
source: "dependency-proofs/PT3/atoms/A3-negative-part-disk-source.md"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the circle-to-area Tonelli bridge in the negative-part estimate"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the normalized polar-coordinate identity and separated measurability, coordinate-change, and finite-bound children"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "linked the radial-circle measurability prerequisite"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-negative-circle-measurability.md|A3-negative-circle-measurability]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 child: circle-to-area Tonelli bridge

## Statement

Let `g : ℂ → ℝ≥0∞` be measurable and let `R > 0`. With normalized angular
measure on the unit circle, the polar-coordinate identity is

```text
∫⁻ z in closedBall 0 R, g z ∂volume
  = ∫⁻ r in Ioc 0 R, (2 * r) •
      (∫⁻ θ in circleMeasure, g (r • exp(i θ)) ∂circleMeasure) ∂volume.
```

The same statement may be expressed with ordinary integrals after the
negative part has been shown finite. Thus a measurable circle-mean bound
`m r ≤ C` for almost every `r ∈ (0,R]` gives
`∫⁻ z in closedBall 0 R, g z ≤ π R^2 C`; in particular the integral is
finite when `C < ∞`. The center point and the boundary have zero planar
measure, so choices at `r = 0` and `r = R` do not affect the result.

## Recovered proof step

Apply Tonelli to the nonnegative integrand in polar coordinates, first on
`Ioc 0 R × circleMeasure`, and use the Jacobian `2r`. The assumed circle-mean
estimate is inserted under the radius integral; integrating `2r` from `0` to
`R` gives `R²`, and the normalized angular-to-planar normalization supplies
the factor `π`. This is the exact bridge needed to turn the subharmonic
circle inequality into local integrability of the negative part.

## Smaller children

- measurability of `(r, θ) ↦ g (r • exp(i θ))` and of its circle integral;
- the polar-coordinate/Tonelli identity for `volume.restrict (closedBall 0 R)`;
- invariance under changing the integrand on the center and circle boundary;
- integration of the bound `C * 2r` on `Ioc 0 R`.

## Dependencies

- measurability of the negative `EReal` part;
- `A3-negative-circle-measurability` for the radial-circle pullback;
- the polar-coordinate/Tonelli theorem for planar Lebesgue measure;
- the finite circle-mean estimate supplied by the subharmonic mean inequality.

## Source correspondence

This is the polar-coordinate step isolated from the local-integrability record
in `A3-negative-part-disk-source`.

## Status

`source-needed-for-decomposition`: the project has no PT3-specific polar
coordinate adapter for this source step yet.
