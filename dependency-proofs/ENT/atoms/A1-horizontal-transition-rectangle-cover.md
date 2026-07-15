---
id: "A1-horizontal-transition-rectangle-cover"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-layer-geometric-split"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the bounded horizontal rectangle cover used by the layer-mass estimate"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-layer-geometric-split.md|A1-layer-geometric-split]]

<!-- atom-query:graph-dependencies:end -->




















































# A1 source atom: bounded horizontal transition cover

## Statement

The part of `Π'' \ Π'` with `x ≤ 0` is contained in the rectangle
`[-1,0] × [-4π/3,4π/3]`.

## Human proof

Membership in `Π''` gives `x > -1` and `|y| ≤ 4π/3`. Intersecting with
`x ≤ 0` gives the displayed rectangle; replacing the open endpoint by a
closed one does not enlarge the area bound in any harmful way.

## Dependencies and source correspondence

This is the bounded-region substep of the transition-layer split used after
NPS (6.5), Section 6.1, p. 26. It depends only on the set-theoretic split;
finite rectangle area and the cutoff-weighted comparison remain separate
children.

## Verification

No Lean check: the selected ENT package has no planar measurable-set or area
interface for `Π'` and `Π''`.
