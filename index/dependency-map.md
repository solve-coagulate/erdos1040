# Dependency Map

## Primary source path

The source notes are recorded in `index/source-bibliography.md` and feed every derived page in the project.

## Current proof skeleton

1. Common-core theorem
2. Corridor deletion
3. Obstruction-to-representation lemma
4. `L^1` cone-separation lemma
5. Exterior buffer lemma
6. Discretization lemma
7. Area transfer lemma
8. Final capacity-one theorem

## Current failure point

The current source material indicates that step 1 is broken because the proof confuses the `P(H)` hull of support sets with the ordinary planar polynomial hull needed for the corridor argument.

Consequently, the long-note conditional assembly is superseded as a route to the target. Its remaining analytic steps may still be useful independently.

## Surviving route

The alternative route suggested by the review note is:

1. Use Green level sets `H_t` to access capacity-greater-than-one information.
2. Sweep suitable measures or root configurations from `H_t` back to `K`.
3. Prove the Green-level regularization lemma, giving a potential positive on almost all of `H`.
4. Apply the positive-potential conditional reduction and discretize to monic polynomials.

The obstruction-deletion formulation remains an alternative route to the same positive-potential reduction.

## How to use this map

- Put the detailed mathematical content in `atoms/`.
- Put route-level reasoning in `strategies/`.
- Put rejected ideas in `failed-approaches/`.
- Update this map when the dependency picture changes.
