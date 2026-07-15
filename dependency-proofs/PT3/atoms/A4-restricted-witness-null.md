---
id: "A4-restricted-witness-null"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A4-singular-level-null-from-integrability"]
source: "A4-polar-area-nullness; restriction-measure monotonicity"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated transfer from the witness singular level to a polar subset on one closed disk"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A4-singular-level-null-from-integrability.md|A4-singular-level-null-from-integrability]]

<!-- atom-query:graph-dependencies:end -->
















































# A4 child: a polar subset is null after restriction to one disk

## Statement

If `S` is polar with witness `u`, and `D` is a measurable closed disk, then
`volume (S ∩ D) = 0`.

## Recovered proof

Apply the preceding child to the restricted measure
`volume.restrict D`. The witness condition gives
`S ∩ D ⊆ {z ∈ D | u z = -∞}`. The restricted singular level is null, and
monotonicity transfers nullity to the smaller intersection. Translate the
restricted-measure conclusion back to ordinary planar volume using
`Measure.restrict_apply` (with measurability of `D`).

## Smaller children

- measurable closed disks in `ℂ`;
- the witness inclusion after intersecting with `D`;
- restricted-measure nullity and its ordinary-volume rewrite.

## Source correspondence

This is Step 2 of the existing A4 proof tree, made explicit so the A4
assembly does not silently conflate local integrability with nullity of an
arbitrary polar subset.

## Status

`source-needed-for-decomposition`: exact Lean restricted-measure rewrites are
not yet checked in a standalone file.
