---
id: "A6-planar-component-theorem"
package: "PT1"
kind: "source"
status: "source-required"
depends_on: []
history: [{"status": "source-required", "date": "2026-07-16", "observation": "isolated as the exact topological leaf named by the A6 proof tree"}]
---
# A6 child: planar complement-component theorem

## Status

`source-required`

This leaf records the exact planar topology theorem needed by the filled-hull
geometry package.

## Statement

For compact `K ⊆ ℂ`, the complement `ℂ \\ K` has a unique unbounded
connected component `U∞(K)`. There exists `R > 0` such that
`ℂ \\ closedBall(0, R) ⊆ U∞(K)`. Consequently every other component of
`ℂ \\ K` is bounded.

## Dependencies

none.

## Source correspondence and acceptance test

Recover the exact planar connected-component theorem used by the PT1 filled-
hull argument, including the outside-disk property and the uniqueness of the
unbounded component. This theorem is the first unresolved source leaf in the
A6 proof tree.
