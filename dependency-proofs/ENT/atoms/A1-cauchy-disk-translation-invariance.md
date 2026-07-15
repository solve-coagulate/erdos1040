---
id: "A1-cauchy-disk-translation-invariance"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-complex-translation-measure", "A1-cauchy-translation-norm-identity"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated translation of the unit disk and radial kernel"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-complex-translation-measure.md|A1-cauchy-complex-translation-measure]]
- [[dependency-proofs/ENT/atoms/A1-cauchy-translation-norm-identity.md|A1-cauchy-translation-norm-identity]]

<!-- atom-query:graph-dependencies:end -->


























































# A1 source atom: translation of the Cauchy disk

## Statement

For fixed `z ∈ ℂ`, the change of variables `u=w-z` maps
`{w : |w-z|<1}` bijectively onto the unit disk and preserves planar area.
Moreover `|w-z|⁻¹ = |u|⁻¹` under this map.

## Human proof

Translation by `-z` is an orientation-preserving affine isometry of
`ℝ²≃ℂ`, with Jacobian determinant one. It sends the defining inequality
`|w-z|<1` to `|u|<1`, and the norm identity follows directly from
`u=w-z`. Applying the measure-preserving change-of-variables theorem reduces
the integral at arbitrary `z` to the integral at the origin.

## Dependencies and smaller children

- the Euclidean identification of `ℂ` with `ℝ²`;
- the affine change-of-variables theorem for planar Lebesgue measure;
- translation invariance of the norm difference.

## Source correspondence and verification

This is the translation step implicit in the local Cauchy-kernel estimate
following NPS (6.5), §6.1, p. 26. No Lean check is appropriate because the
ENT package does not yet select a planar measure representation.
