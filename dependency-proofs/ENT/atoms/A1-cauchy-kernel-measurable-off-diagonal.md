---
id: "A1-cauchy-kernel-measurable-off-diagonal"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-kernel-continuity"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated measurability and the removable singleton singularity for the local kernel"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split off-diagonal continuity from the null-set modification step"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-kernel-continuity.md|A1-cauchy-kernel-continuity]]

<!-- atom-query:graph-dependencies:end -->





























































# A1 source atom: measurability of the local Cauchy kernel



## Statement

For fixed `z`, the function `w ↦ 1/|w-z|` is Borel measurable on
`ℂ \ {z}`. Assigning any finite value at `z` produces a Lebesgue-measurable
function on `ℂ`, because the singleton `{z}` has planar area zero.

## Human proof

The map `w ↦ |w-z|` is continuous. Reciprocal on `(0,∞)` is continuous, so
composition gives Borel measurability off the zero set. The zero set is the
singleton `{z}`; changing a measurable function on this null set preserves
Lebesgue measurability. This supplies the measurable representative needed
before applying Tonelli or polar coordinates.

## Dependencies and smaller children

- [`A1-cauchy-kernel-continuity`](A1-cauchy-kernel-continuity.md) for
  off-diagonal continuity;
- characterization `{w : |w-z|=0}={z}`;
- planar Lebesgue nullity of singletons.

## Source correspondence and verification

This hypothesis is normally suppressed in the local-integrability sentence
after NPS (6.5), §6.1, p. 26. No Lean check is appropriate: the selected ENT
formalization has no planar Lebesgue-integral API for this kernel.
