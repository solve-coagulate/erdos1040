---
id: "A1-cauchy-far-field-total-mass-reduction"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-far-field-reciprocal-inequality", "A1-layer-integrability-split"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated reduction of the far-field Cauchy integral to total layer mass"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-far-field-reciprocal-inequality.md|A1-cauchy-far-field-reciprocal-inequality]]
- [[dependency-proofs/ENT/atoms/A1-layer-integrability-split.md|A1-layer-integrability-split]]

<!-- atom-query:graph-dependencies:end -->




















































# A1 source atom: far-field total-mass reduction

## Statement

For every center `z`, the far-field integral satisfies
`∫_{|ζ-z|≥1} M(ζ)/|z-ζ| dA(ζ) ≤ ∫ M(ζ) dA(ζ)`.

## Human proof

On `|ζ-z| ≥ 1`, the reciprocal kernel is at most one. Multiply this
pointwise inequality by the nonnegative layer majorant and integrate. The
remaining total mass is finite once the bounded horizontal piece and the two
finite-width vertical tails in `A1-layer-integrability-split` are established.

## Source correspondence and verification

This is the far-field half of the uniform boundedness argument after NPS
(6.5), Section 6.1, p. 26. No Lean check is claimed because the relevant
planar nonnegative-integral interface is not in the selected ENT package.
