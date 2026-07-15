---
id: "A1-cutoff-dbar-source-interface"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cutoff-dbar-product-calculation", "A1-symmetric-cutoff-source"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated the source regularity and support contract for F"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cutoff-dbar-product-calculation.md|A1-cutoff-dbar-product-calculation]]
- [[dependency-proofs/ENT/atoms/A1-symmetric-cutoff-source.md|A1-symmetric-cutoff-source]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: cutoff-derived source contract

## Statement

For the symmetric smooth cutoff `χ`, the function
`F(w) = exp(exp w) ∂̄χ(w)` is supported in `Π'' \ Π'`, is smooth, and obeys
the layer majorant required by the Cauchy-transform estimates.

## Human proof

Apply the coordinate product calculation for `∂̄χ` to the horizontal and even
vertical factors. The derivative vanishes on both plateau regions, so its
support lies in the transition layer. Smoothness follows from the smooth
factors and the entire iterated exponential. The modulus identity and bounded
derivative estimate give the majorant; its integrability is delegated to the
layer-decay atom.

## Dependencies and smaller children

- `A1-cutoff-dbar-product-calculation`;
- `A1-symmetric-cutoff-source`;
- `A1-layer-majorant-source` for global majorant integrability.

## Source correspondence and verification

This recovers the source regularity implicit in NPS equation (6.5), §6.1,
p. 26. No Lean check is appropriate: smooth planar `∂̄`, support, and area
measure interfaces are absent from the selected ENT formalization.
