---
id: "A1-cauchy-kernel-borel-on-complement"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-kernel-measurable-off-diagonal"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated the measurable-kernel restriction used by the area integral"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-kernel-measurable-off-diagonal.md|A1-cauchy-kernel-measurable-off-diagonal]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: Cauchy kernel on the punctured layer

## Statement

For fixed `z`, the function `w ↦ 1 / (z - w)` is Borel measurable on
`ℂ \ {z}`. Restricting it to a measurable punctured layer and multiplying by
a measurable source preserves measurability.

## Human proof

The map `w ↦ z-w` is continuous, and inversion is continuous on
`ℂ \ {0}`. Their composition is continuous on the punctured domain, hence
Borel measurable there. Restriction and multiplication preserve
measurability. The omitted point is handled separately by the local estimate.

## Dependencies and smaller children

- `A1-cauchy-kernel-measurable-off-diagonal` for the measurable-space
  convention;
- measurability of the layer and source;
- a later a.e.-extension lemma if a globally defined integrand is required.

## Source correspondence and verification

This makes explicit the measurability hypothesis suppressed in the Cauchy
area integral following NPS (6.5), §6.1, p. 26. No Lean check is appropriate
yet: the selected ENT package has no agreed punctured-layer integral
interface.
