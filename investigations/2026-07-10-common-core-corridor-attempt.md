# Common-Core Corridor Attempt

## Status

failed

## Date

2026-07-10

## Primary Question

Can representing measures for a state on `P(H)` be forced to share a point in the ordinary planar polynomial hulls of their supports, allowing a thin corridor to delete all such measures?

## Read First

- [`atoms/common-core-theorem.md`](../atoms/common-core-theorem.md)
- [`atoms/small-area-deletion.md`](../atoms/small-area-deletion.md)
- [`failed-approaches/common-core-hull-confusion.md`](../failed-approaches/common-core-hull-confusion.md)

## Assumptions and Conventions

- `H` is compact and polynomially convex.
- `A=P(H)` and `phi` is a state on `A`.
- `I(E)={f in A : f|_E=0}` for a compact support set `E`.

## Attempt

1. For each representing support `E_j`, form the ideal `I(E_j)`.
2. Assume finitely many ordinary planar hulls `hull(E_j)` have empty intersection.
3. Use the ideal-hull identity to conclude `I(E_1)+...+I(E_m)` is dense in `A`.
4. Approximate `1` by sums `f_1+...+f_m` with `f_j` vanishing on `E_j`.
5. Apply the corresponding representing measures to obtain `phi(1)=0`, contradicting that `phi` is a state.
6. Choose the resulting common point `x`, delete a thin corridor from `x` to the exterior, and use connectedness of the complement to make the remaining set polynomially convex.

## Checks and Counterexamples

The transition in Step 3 is invalid: the ideal hull is an `A`-hull, not automatically the ordinary planar polynomial hull.

The review note's test case takes `H` to be the closed unit disk, `A=P(H)` the disk algebra, and `E` a nontrivial boundary arc. Then `I(E)=0`, so the `A`-hull is all of `H`, whereas the ordinary planar polynomial hull is just the arc.

## Result

failed route

The ideal argument may establish a common point in algebraic hulls, but it does not establish the geometric common point required by the corridor argument. The downstream deletion and assembled proof cannot use this route as written.

## Promotion Decision

- Atom updated: [`atoms/conditional-capacity-one-theorem.md`](../atoms/conditional-capacity-one-theorem.md)
- Failure record updated: [`failed-approaches/common-core-hull-confusion.md`](../failed-approaches/common-core-hull-confusion.md)
- Exact blocker: a replacement theorem must connect the relevant `A`-hulls to the ordinary planar hulls needed for a corridor.
