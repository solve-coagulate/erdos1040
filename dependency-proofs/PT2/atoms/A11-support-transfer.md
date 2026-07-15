---
id: "A11-support-transfer"
package: "PT2"
kind: "source"
status: "source-required"
depends_on: ["A11-point-mass-balayage", "A6-filled-hull-geometry"]
source: "Saff Section 3, equations (3.14)--(3.16), plus PT1 frontier(H) ⊆ K"
history: [{"status": "source-required", "date": "2026-07-15", "observation": "created by the A11 source decomposition"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT2/atoms/A11-point-mass-balayage.md|A11-point-mass-balayage]]
- [[dependency-proofs/PT1/atoms/A6-filled-hull-geometry.md|A6-filled-hull-geometry]]

<!-- atom-query:graph-dependencies:end -->



# A11 child: transfer outer-boundary support to K

## Statement

If `ω_a` is the swept measure from `A11-point-mass-balayage`, then its source
support on `∂Ω` rewrites to support on `frontier(H)`, and PT1 gives
`frontier(H) ⊆ K`. Conclude `ω_a Kᶜ = 0`.

## Dependencies

- `A11-point-mass-balayage` for the source support field;
- `A6-filled-hull-geometry` for `∂Ω = frontier(H)` and the inclusion into `K`.

## Source correspondence and acceptance test

Verify that Saff’s boundary support is the outer boundary represented by
`frontier(H)`, then perform the PT1 transfer. Do not replace this with an
unsupported assertion that balayage is automatically carried by the original
`K`.

## Status

`source-required`; the measure-zero conclusion is local once the two support
and inclusion statements are available.
