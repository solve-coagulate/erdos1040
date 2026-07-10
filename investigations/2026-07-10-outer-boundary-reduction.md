# Outer-Boundary Reduction

## Status

inconclusive

## Date

2026-07-10

## Primary Question

Can the arbitrary compact capacity-one problem be reduced without loss to a
root set on the outer boundary of its filled hull?

## Read First

- [`atoms/empty-interior-hull-theorem.md`](../atoms/empty-interior-hull-theorem.md)
- [`atoms/smooth-filled-hull-theorem.md`](../atoms/smooth-filled-hull-theorem.md)
- [`atoms/balayage-potential-identity.md`](../atoms/balayage-potential-identity.md)

## Assumptions and Conventions

- `H=bK` is the filled polynomial hull of a compact `K`.
- `B=partial H` is the outer boundary, not the possibly larger original root
  set `K`.

## Attempt

1. A point of `partial H` cannot have positive distance from `K`: a disk
   avoiding `K` and meeting the unbounded complement would put that point
   outside `H`. Hence `B subset K`.
2. Since `H` is filled, it is polynomially convex. The maximum-modulus
   principle on its interior components gives `|p|_H=|p|_B` for every
   polynomial `p`. Hence `H=bB`.
3. Capacity is invariant under polynomial hull, so `cap(B)=cap(H)=cap(K)`.
4. Root inclusion gives `mu(K)<=mu(B)`. Thus a proof using roots on `B`
   suffices for the original `K`.

## Checks and Counterexamples

- For `H=closed(D)`, this recovers the circle-root formulation.
- `B` has empty interior, but `bB=H` may have large nonempty interior. The
  Mergelyan argument for an *empty filled hull* therefore does not apply.

## Result

observation

The residual problem may be stated entirely for outer boundaries of
capacity-one filled compacta. This explains why boundary-root constructions
cover every compact sharing a smooth or polynomial-lemniscate hull.

## Promotion Decision

- Atom created: [`atoms/outer-boundary-root-reduction.md`](../atoms/outer-boundary-root-reduction.md).
- Exact remaining case: an arbitrary rough outer boundary whose filled hull
  has nonempty interior.
