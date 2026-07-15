# PT1 A6 filled-hull geometry split

## Status

in-progress

## Date

2026-07-16

## Primary Question

What is the exact topological source leaf for `A6-filled-hull-geometry`, and
how should it be wired into the PT1 atom graph without creating a cycle?

## Read First

- `dependency-proofs/PT1/atoms/A6-filled-hull-geometry.md`
- `dependency-proofs/PT1/atoms/A6-filled-hull-geometry-proof-tree.md`
- `dependency-proofs/PT1/atoms/A6-exterior-domain-filling.md`
- `dependency-proofs/PT1/atoms/A6-capacity-invariance.md`
- `dependency-proofs/PT1/geometry-proof-draft.md`
- `dependency-proofs/PT1/source-import-packet.md`

## Assumptions and Conventions

- The A6 proof tree names the planar complement-component theorem as the
  first unresolved source leaf.
- `filledHull(K)` is defined from the selected unbounded component of
  `ℂ \\ K`.
- The active goal is to make the A6 root and its related PT1 children point
  at the shared topological leaf, not at each other.

## Attempt

1. The root A6 atom currently has empty metadata dependencies, so it remains
   a frontier leaf even though its proof tree is already decomposed.
2. The existing child `A6-exterior-domain-filling` currently depends on the
   root A6 atom, which would create a cycle if the root were wired directly
   to that child.
3. The proof tree names a more primitive leaf: the planar complement-
   component theorem supplying uniqueness of the unbounded component and the
   outside-disk property.
4. That leaf can be named explicitly and shared by both the root geometry
   atom and the exterior-domain child.

## Checks and Counterexamples

- Confirmed that the issue is not a missing PT2-style source citation; the
  A6 tree already exposes the exact topological blocker.
- Confirmed that adding the existing child directly as a dependency of the
  root would create a cycle because the child currently points back to the
  root.
- Confirmed that the new leaf can be shared by the root geometry atom and
  the exterior-domain child without inventing a new interface.

## Result

Observation: `A6` needs a dedicated planar-component source leaf, not a
direct edge to one of its current descendants. The next update should wire
the root and its exterior-domain child to that new leaf and leave the
capacity-invariance branch separate.

## Promotion Decision

- New atom created: `dependency-proofs/PT1/atoms/A6-planar-component-theorem.md`
- Next useful test: rerun the frontier query after rewiring the PT1 A6
  dependencies so the root no longer appears as a frontier leaf.
