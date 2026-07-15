---
id: "A1-horizontal-transition-mass-with-cutoff"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-horizontal-rectangle-area", "A1-cutoff-dbar-source-interface"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "connected the cutoff derivative bound to the compact horizontal mass estimate"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-horizontal-rectangle-area.md|A1-horizontal-rectangle-area]]
- [[dependency-proofs/ENT/atoms/A1-cutoff-dbar-source-interface.md|A1-cutoff-dbar-source-interface]]

<!-- atom-query:graph-dependencies:end -->





























































# A1 source atom: cutoff-weighted horizontal mass

## Statement

If the cutoff supplies `|∂̄χ| ≤ B` on the horizontal transition, then
`|exp(exp ζ) ∂̄χ(ζ)|` has finite area integral there.

## Human proof

The modulus identity rewrites the exponential factor as
`exp(exp x cos y)`. The derivative bound gives the pointwise comparison with
`B exp(exp x cos y)`. The horizontal rectangle atom proves that this latter
majorant has finite area integral; comparison finishes the claim.

## Dependencies and smaller children

- `A1-cutoff-dbar-source-interface` for the uniform derivative bound;
- `A1-horizontal-rectangle-area` for the finite-area comparison;
- the modulus identity and integral monotonicity.

## Source correspondence and verification

This is the cutoff-specific compact contribution to the NPS Cauchy-transform
boundedness estimate. It remains a human source atom pending the planar
smooth-cutoff and area-measure interface.
