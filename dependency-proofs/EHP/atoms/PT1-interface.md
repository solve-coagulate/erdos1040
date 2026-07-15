---
id: "PT1-interface"
package: "PT1"
kind: "interface"
status: "assembly"
depends_on: ["A6-capacity-invariance", "A6-filled-hull-geometry", "A7-equilibrium-frostman", "A9-green-theory"]
history: [{"status": "assembly", "date": "2026-07-15", "observation": "package interface added as the depth-one EHP dependency"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT1/atoms/A6-capacity-invariance.md|A6-capacity-invariance]]
- [[dependency-proofs/PT1/atoms/A6-filled-hull-geometry.md|A6-filled-hull-geometry]]
- [[dependency-proofs/PT1/atoms/A7-equilibrium-frostman.md|A7-equilibrium-frostman]]
- [[dependency-proofs/PT1/atoms/A9-green-theory.md|A9-green-theory]]

<!-- atom-query:graph-dependencies:end -->


# PT1 interface proof

## Statement

Construct the PT1 capacity, equilibrium, and Green-theory package required by
the main EHP proof.

## Source correspondence

See [PT1 README](../../PT1/README.md) and its linked source proof draft.

## Scheduling

This interface is a depth-one child of `EHP-capacity-one`. Its package atoms
are expanded only after this node has been classified as decomposed.
