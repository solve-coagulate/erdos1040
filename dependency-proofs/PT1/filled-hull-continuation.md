# Filled-hull continuation lemma

## Status: fallback route

The active PT1/PT2 source route does not use this lemma. PT1 applies Frostman
directly to the filled hull, and PT2 uses Saff's unbounded-domain balayage
identity directly on the complement of the exterior domain. This file remains
valuable as a complete proof contract if a future source formulation exposes
only boundary or outer-support data.

## Purpose

The compact-set Frostman theorem and a weaker outer-boundary balayage theorem are
naturally stated on `K` or on the outer boundary of the filled hull. The
current PT1 and PT2 fields use the whole filled hull. This document isolates
the exact continuation theorem required to bridge those domains.

## Shared harmonic continuation statement

Let `D` be a bounded connected component of the complement of a compact planar
set, and let `N ⊆ frontier(D)` be polar. Suppose `u` is harmonic on `D` and
satisfies:

1. `u` has the required finite upper and lower boundary behavior on `D`;
2. `limsup_{z→ξ, z∈D} u(z) ≤ 0` for every `ξ ∈ frontier(D) \ N`;
3. the exceptional set `N` is invisible to harmonic measure for `D`.

Then the q.e. maximum principle gives `u ≤ 0` on `D`. Applying the same
statement to `-u` when the corresponding lower boundary inequality holds
gives `u = 0` on `D`.

The exact formal version should use the source’s notion of quasi-continuous
boundary limit rather than silently replacing it by pointwise continuity at
irregular boundary points.

## Complete proof under the continuation contract

The following is the proof that the adapter may use once the source-specific
maximum-principle contract has been established. It is deliberately separated
from the source theorem that supplies that contract.

Let `D` be one bounded complementary component and let `N` be the named polar
exceptional set. Write

```text
u(z) = U^mu(z) - c.
```

Assume `u` is harmonic on `D`. On `frontier(D) \ N`, the source boundary
identity gives the upper boundary inequality for `u`, and the corresponding
identity for the opposite normalization gives the upper boundary inequality
for `-u`. The source q.e. maximum principle therefore gives

```text
u <= 0 on D,       -u <= 0 on D.
```

The two inequalities imply `u=0` pointwise on `D`. Notice that this argument
does not add `frontier(D)` to the exceptional set: `N` is retained, while the
component interior is proved exactly. Repeating it for every bounded
component and combining it with the original q.e. identity on `K` proves the
identity on `H(K) \ N`.

For PT1, the boundary identity is the Frostman identity and the constant is
`V_K` in the source convention, or `log(cap K)` after changing signs. The
Frostman exceptional set is contained in `K`, so it supplies the named set
needed on every component boundary. The lower-bound hypothesis is obtained by
applying the same source theorem to the opposite difference (or from the
source's two-sided q.e. equality and local integrability); it must be stated
explicitly in the adapter contract.

For PT2, the boundary identity is the one-pole balayage identity. Here the
source boundary set must cover every bounded component boundary. Outer support
alone is insufficient for an inner hole. Once that coverage and the two-sided
boundary-limit hypotheses are supplied, the same two applications of the q.e.
maximum principle prove the one-pole identity throughout `H(K) \ N`.

Thus the formal obligation is exactly the source-specific q.e. maximum
principle plus the two boundary-limit inequalities. No unproved assertion
that outer-boundary data automatically propagates across holes is permitted.

## PT1 application

Use the source convention

```text
U_source^ω_K = V_K q.e. on K,
```

and let `D` be a bounded component of `ℂ \ K`. The equilibrium measure is
supported on the outer boundary, so its logarithmic potential is harmonic on
`D`. The Frostman upper bound gives the required one-sided inequality, while
the q.e. boundary equality supplies the boundary data. The lower bound needed
for the two-sided conclusion comes from the compact support and local
integrability of the logarithmic kernel on `D`.

The continuation lemma gives `U_source^ω_K = V_K` on every bounded component.
The exceptional set on the final filled hull can remain the original polar
set from the Frostman statement on `K`: the continuation proves equality at
every point in each bounded component, so no union over components is needed.
Since the filled hull is `K` together with those components, this yields

```text
U_source^ω_K = V_K q.e. on filledHull(K).
```

After changing signs, this is the project identity
`U_project^ω_K = log(cap K)` q.e. on the filled hull. At capacity one the
constant is zero.

The proof must explicitly identify the original polar exceptional set and
show that it supplies q.e. boundary data on every component. It cannot simply
say that the entire boundary is regular or silently form an uncontrolled
union of component-wise exceptional sets.

## PT2 application

For a pole `a` exterior to `H`, let

```text
u(z) = U_project^{ω_a}(z) - log|z-a| + g_K(a).
```

The source balayage theorem must give `u=0` q.e. on a boundary set that meets
the boundary of every bounded complementary component of `ℂ \ K`—in
particular, an identity q.e. on all of `K` is sufficient. An identity only on
the outer support is not sufficient by itself: it supplies no boundary data
on an inner hole. Under this boundary-coverage hypothesis,
`log|z-a|` is harmonic on `H`, and the swept potential is harmonic in each
bounded complementary component away from its boundary support. Applying the
q.e. maximum principle componentwise gives `u=0` throughout `H` outside the
named exceptional set.

This is the fallback B2b continuation for PT2. If the source theorem already
states the whole-hull identity, it discharges B2b directly; otherwise the
source must provide the harmonic-measure invisibility and boundary-limit
lemmas used here.

## Exact remaining theorem

The shared theorem to prove or import should expose, in a form suitable for
both adapters:

```text
polar_qe_harmonic_continuation
  (D : bounded complementary component)
  (u : harmonic function on D)
  (hboundary : u = 0 quasi-everywhere on frontier(D))
  (hcoverage : frontier(D) is covered by the source q.e. boundary set)
  (hregularity : source-specific finite boundary behavior) :
  u = 0 on D.
```

The `hregularity` argument must be made concrete when the source adapter is
implemented. Until then, this file is a narrowed and reusable statement of
the historical PT1 G4b and PT2 B2b obligations, not a claim that either is an
active assumption of the direct source route.
