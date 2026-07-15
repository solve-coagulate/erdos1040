---
id: "A1-cauchy-near-diagonal-constant-comparison"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-near-diagonal-polar-integrability", "A1-layer-majorant-source"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the bounded-majorant comparison for the local Cauchy singularity"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-near-diagonal-polar-integrability.md|A1-cauchy-near-diagonal-polar-integrability]]
- [[dependency-proofs/ENT/atoms/A1-layer-majorant-source.md|A1-layer-majorant-source]]

<!-- atom-query:graph-dependencies:end -->




















































# A1 source atom: near-diagonal constant comparison

## Statement

If the layer majorant satisfies `M ≤ M₀` on the local transition region, then
for every center `z`,
`∫_{|ζ-z|<1} M(ζ)/|z-ζ| dA(ζ) ≤ 2π M₀`.

## Human proof

Restricting the integration domain can only decrease the nonnegative integral.
Translate by `w = ζ-z`; the unit disk becomes the unit disk about zero and
the Jacobian is one. The integral is therefore bounded by `M₀` times
`∫_{|w|<1} |w|⁻¹ dA(w) = 2π`, using the polar evaluation atom.

## Source correspondence and verification

This is the constant-comparison child of the near-diagonal estimate in the
boundedness argument after NPS (6.5), Section 6.1, p. 26. No Lean check is
appropriate without the planar translation and area-integral interfaces.
