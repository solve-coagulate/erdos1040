---
id: "A6-filled-hull-geometry"
package: "PT1"
kind: "source"
status: "source-required"
depends_on: ["A6-planar-component-theorem"]
history: [{"status": "source-required", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "source-required", "date": "2026-07-16", "observation": "wired to the explicit planar-component source leaf named by the proof tree"}]
---
# A6 atom: filled-hull geometry

## Status

`source-required`

The compactness, inclusion, and frontier arguments are written below, but the
component facts needed to justify them have not been proved in the local
mathematical library.

The recursive decomposition is recorded in the
[depth-first proof tree](A6-filled-hull-geometry-proof-tree.md).

<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT1/atoms/A6-planar-component-theorem.md|A6-planar-component-theorem]]

<!-- atom-query:graph-dependencies:end -->

## Statement

For compact `K ⊆ ℂ`, let `U∞(K)` be the unbounded component of `ℂ \ K` and
`H(K) = ℂ \ U∞(K)`. Then `H(K)` is compact, `K ⊆ H(K)`, and
`frontier(H(K)) ⊆ K`. The same `U∞(K)` is the exterior domain used by the
Green and balayage source theorems.

## Human proof atom

Compactness follows once the unbounded component contains the complement of a
closed disk: `H(K)` is then closed and bounded. Inclusion follows from
`U∞(K) ⊆ ℂ \ K`. For frontier inclusion, a point of `frontier(H(K)) \ K`
would lie in a component of `ℂ \ K`; if that component is bounded it is
filled into `H(K)`, while if it is unbounded it is `U∞(K)`. Either case gives
an open neighborhood contained entirely on one side of the frontier, a
contradiction.

## Dependencies

- A6 planar complement-component theorem;
- standard connected-component and frontier topology.

## Source obligation

Identify the exact topology/potential-theory source used for these component
facts and verify that its “outer boundary” and “filled hull” agree with the
project definitions. The Green/balayage source must use this same exterior
component, not merely an arbitrary connected component.

## Acceptance test

The local proof must produce compactness, inclusion, frontier inclusion, and
the exterior-complement identity without any equilibrium or Green theorem.
