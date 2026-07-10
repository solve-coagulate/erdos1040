# Equilibrium Collar Sweep Gives No Positivity

## Status

failed

## What was tried

Use the equilibrium measure on an outer Green level set and sweep it directly
back to the boundary of the capacity-one set, hoping that its swept potential
is positive on most of the filled hull.

## Why it fails

Already for `H=closed(D)` and `K=boundary(D)`, let `R=e^t>1` and let
`sigma_R` be normalized arclength on `{|a|=R}`. For `a` on that circle, the
logarithmic balayage `beta_a` of `delta_a` to `K` satisfies, for `|z|<=1`,

`U^(beta_a)(z)=log|z-a|-log R`.

After averaging in `a` against `sigma_R`, the swept measure `beta` has

`U^beta(z)=integral log|z-a| d sigma_R(a)-log R=0`

throughout `closed(D)`, by the circle mean-value identity. Thus this most
natural collar measure lands exactly at the zero-potential barrier; it cannot
supply the strict positivity required by the Green-level regularization lemma.

## Use Going Forward

A Green-level proof must use a non-equilibrium collar measure and establish a
strict area estimate before sweeping. Capacity scaling and balayage alone
cannot create that estimate.

## Source Record

- Independent unit-disk check recorded in
  [`investigations/2026-07-10-discretization-and-collar-tests.md`](../investigations/2026-07-10-discretization-and-collar-tests.md)
- Related route: [`strategies/green-level-strategy.md`](../strategies/green-level-strategy.md)
