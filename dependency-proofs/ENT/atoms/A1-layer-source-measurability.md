---
id: "A1-layer-source-measurability"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-layer-majorant-source", "A1-symmetric-cutoff-source"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated measurability of the cutoff-source layer before integration"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-layer-majorant-source.md|A1-layer-majorant-source]]
- [[dependency-proofs/ENT/atoms/A1-symmetric-cutoff-source.md|A1-symmetric-cutoff-source]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: measurable source layer

## Statement

For `F(w) = exp(exp w) ∂̄χ(w)`, the transition layer `Π'' \ Π'` is measurable,
`F` is measurable there, and the absolute-value majorant used for the Cauchy
transform is a measurable nonnegative function.

## Human proof

The strip regions are defined by continuous coordinate inequalities, hence are
Borel. The cutoff is smooth, the iterated exponential is entire, and products
and norms of these functions are measurable. The modulus identity and the
derivative bound produce the majorant; integrability is a separate obligation.

## Dependencies and smaller children

- `A1-symmetric-cutoff-source`;
- `A1-layer-majorant-source`;
- continuity-to-Borel measurability for strip inequalities.

## Source correspondence and verification

This makes explicit regularity silently used in NPS (6.5), §6.1. No Lean
check is appropriate: the ENT package has not fixed its smooth planar source
and area-integral interface.
