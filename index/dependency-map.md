# Dependency Map

## Primary source path

The source notes are recorded in `index/source-bibliography.md` and feed every derived page in the project.

## Current proof skeleton

1. Common-core theorem
2. Corridor deletion
3. Obstruction-to-representation lemma (proved)
4. `L^1` cone-separation lemma (proved, conditional on no obstruction)
5. Exterior buffer lemma (proved)
6. Discretization lemma (proved)
7. Area transfer lemma (proved)
8. Final capacity-one theorem

## Current failure point

The current source material indicates that step 1 is broken because the proof confuses the `P(H)` hull of support sets with the ordinary planar polynomial hull needed for the corridor argument.

Consequently, the long-note conditional assembly is superseded as a route to the target. Its remaining analytic steps may still be useful independently.

## Completed route

The external-circle route proves the target:

1. Build a centered harmonic-polynomial separator positive outside a thin
   strip in `H`.
2. Encode it as a bounded signed Fourier perturbation of a large exterior
   circle.
3. Add a constant circle density to make that measure positive; its swept
   potential is identically zero on `H`.
4. Sweep the positive measure to `partial(bK) subset K`, obtaining the
   separator as its potential quasi-everywhere on `H`.
5. Apply the positive-potential conditional reduction and discretize to monic
   polynomials.

The obstruction-deletion formulation remains an alternative historical route,
but it is no longer needed for the target theorem.

The disk and smooth-domain proofs both pass through the stronger sufficient
condition of a bounded signed density relative to equilibrium measure whose
potential is positive off small area; see
[`atoms/equilibrium-density-separator-implies-mu-zero.md`](../atoms/equilibrium-density-separator-implies-mu-zero.md).

A conditional rough-boundary extension replaces smooth boundary densities by
interior balayage and `L^1` density approximation. Its exact new input is
boundary single-layer uniqueness; see
[`open-questions/boundary-single-layer-uniqueness.md`](../open-questions/boundary-single-layer-uniqueness.md).

The ordinary strict-capacity result controls `{|P|<=1}` only and is not step
3: its insufficiency after sweeping is established in
[`failed-approaches/green-level-capacity-lift-alone.md`](../failed-approaches/green-level-capacity-lift-alone.md).

The case `interior(H)=empty` is now discharged by Mergelyan uniqueness; see
[`atoms/empty-interior-hull-theorem.md`](../atoms/empty-interior-hull-theorem.md).
For every `K`, roots may be restricted to `partial(bK)` without changing the
filled hull or capacity; see
[`atoms/outer-boundary-root-reduction.md`](../atoms/outer-boundary-root-reduction.md).
The case where `H` is the closure of a bounded `C^2` domain is also discharged
without requiring `K=H`, because the literature construction uses only outer
boundary roots; see
[`atoms/smooth-filled-hull-theorem.md`](../atoms/smooth-filled-hull-theorem.md).

## How to use this map

- Put the detailed mathematical content in `atoms/`.
- Put route-level reasoning in `strategies/`.
- Put rejected ideas in `failed-approaches/`.
- Update this map when the dependency picture changes.
