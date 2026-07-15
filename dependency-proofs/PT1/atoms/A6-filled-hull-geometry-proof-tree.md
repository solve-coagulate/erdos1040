---
id: "A6-filled-hull-geometry-proof-tree"
package: "PT1"
kind: "structural"
status: "unclassified"
depends_on: []
history: [{"status": "unclassified", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A6 filled-hull geometry: depth-first proof tree

## Target

For compact `K subset ℂ`, let `U∞(K)` be the unbounded component of `ℂ \\ K`
and `H(K)=ℂ \\ U∞(K)`. Prove that `H(K)` is compact, `K subset H(K)`, and
`frontier(H(K)) subset K`, with the same exterior domain used by PT1/PT2.

## Tree

### 1. Establish the exterior component

1. `ℂ \\ K` is open because `K` is compact/closed.
2. The unbounded component exists and is unique.
3. Outside a sufficiently large closed disk, every point lies in the same
   unbounded component.
4. Every other component is bounded.

First external topology leaf:

- [`A6-planar-component-theorem`](A6-planar-component-theorem.md), the planar
  connected-component theorem supplying existence/uniqueness and the
  outside-disk property for the complement of a compact set.

The project definition of “unbounded component” must be checked against the
source's outer-domain definition; component names are not evidence of
semantic agreement.

### 2. Prove compactness of the filled hull

1. `H(K)` is closed as the complement of the open set `U∞(K)`.
2. The outside-disk property gives `H(K) subset closedBall(0,R)`.
3. A closed subset of a compact closed disk is compact.

Leaves:

- openness of connected components of an open set;
- compactness of closed disks in `ℂ`;
- closed-subset compactness.

### 3. Prove inclusion

Since `U∞(K) subset ℂ \\ K`, take complements to obtain `K subset H(K)`.

Leaves:

- complement antitonicity;
- set-complement involution.

### 4. Prove frontier inclusion

Let `z in frontier(H(K))` and assume `z notin K`. The open set `ℂ \\ K`
has a component containing `z`.

1. If that component is bounded, it is filled into `H(K)`, making `z` an
   interior point of `H(K)`.
2. If it is unbounded, it is `U∞(K)`, making `z` an interior point of the
   complement of `H(K)`.
3. Both contradict the frontier condition.

Leaves:

- component containment and relative openness;
- bounded-component characterization of filling;
- frontier excludes both interior cases;
- uniqueness of the unbounded component.

## Honest status

`source-required`.

The compactness and set-arithmetic leaves are elementary after the component
theorem. The exact planar component/outer-boundary theorem is the unresolved
topological leaf; no equilibrium or Green theorem is used here.
