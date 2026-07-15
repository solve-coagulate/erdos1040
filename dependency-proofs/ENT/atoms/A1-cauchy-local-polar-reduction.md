---
id: "A1-cauchy-local-polar-reduction"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-unit-disk-polar-evaluation", "A1-cauchy-near-diagonal-polar-integrability"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "separated local Cauchy-kernel control from the global layer estimate"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-unit-disk-polar-evaluation.md|A1-cauchy-unit-disk-polar-evaluation]]
- [[dependency-proofs/ENT/atoms/A1-cauchy-near-diagonal-polar-integrability.md|A1-cauchy-near-diagonal-polar-integrability]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: local polar reduction at the singularity

## Statement

For a bounded source `F` on a disk around `z`,
`∫_{|w-z|<r} |F(w)| / |z-w| dA(w)` is bounded by a constant times `r`,
uniformly in `z` after translating the disk. In particular, the singularity
is locally integrable.

## Human proof

Translate with `w=z+u`, then use polar coordinates `u=ρe^{it}`. The area
Jacobian contributes `ρ`, cancelling `1/ρ`, so the kernel integral is
`∫₀ʳ∫₀²π dtdρ = 2πr`. Multiplication by the bound for `F` gives the claim.

## Dependencies and smaller children

- `A1-cauchy-unit-disk-polar-evaluation`;
- `A1-cauchy-near-diagonal-polar-integrability`;
- a local boundedness or essential-bound statement for `F`.

## Source correspondence and verification

This recovers the near-diagonal part of the “readily follows” boundedness
claim after NPS (6.5), §6.1, p. 26. No Lean check is appropriate until the
formal package fixes area measure, polar coordinates, and a.e. bounds.
