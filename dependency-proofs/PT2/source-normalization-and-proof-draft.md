# PT2 exterior balayage: source-normalized draft

## Status

needs-check: the one-pole identity is supported by the cited balayage
theorems, but sign, domain, support, and exceptional-set conversions must be
formalized explicitly.

## Domain and sign conventions

Let H be the filled hull of compact capacity-one K and Omega = C minus H.
For a in Omega, let omega_a be harmonic measure on the outer boundary,
viewed as a measure on K.

With the project convention U = integral log |z-w|, the desired identity is

    U^(omega_a)(z) = log |z-a| - g_K(a)

quasi-everywhere on H.

This is the target domain of the active adapter. Use the unbounded-domain
balayage formulas in Saff, equations (3.14)--(3.16), with `Omega` as the
exterior component. They state the identity q.e. on the complement of
`Omega`, namely the whole filled hull. The continuation file is retained only
as a fallback for a weaker source formulation.

The archived Pritsker paper uses the opposite logarithmic-potential
normalization in its weighted-energy discussion. Its equation (5.11) writes
the balayaged potential as the original potential plus a Green correction.
Converting log(1/|z-w|) to log |z-w| changes both signs and gives the project
formula above. This conversion must appear in the final adapter.

## Draft proof from one-pole balayage

1. Construct harmonic measure omega_a for Omega with pole a. It is a
   probability measure carried by the outer boundary.
2. The outer-boundary inclusion from PT1 puts its support inside K.
3. Apply the unbounded-domain one-pole balayage theorem to the logarithmic
   kernel. It gives a polar exceptional set `N_a` and the displayed identity
   on `H` minus `N_a`, with correction constant `g_Omega(a,infinity)`.
4. Convert the source potential sign and the correction constant to the
   project formula `log |z-a| - g_K(a)`.
5. Use the theorem's kernel-integrability clause, or prove local integrability
   directly from compact support and the planar logarithmic singularity, on
   H minus N_a.
6. For finitely many poles a_j, use finite-union closure for polar sets.
   Summing the one-pole identities gives the finite superposition identity
   used by the exterior-circle construction.

## Exact source obligations

Saff equations (3.14)--(3.16), together with Saff--Totik Theorem II.4.4,
are the primary one-pole source. Pritsker equation (5.11) is a useful
normalization cross-check. The adapter must record:

- whether the unbounded-domain theorem is applied so that its complement is
  the whole filled hull, rather than only the outer support;
- whether support is the outer boundary or a regularized boundary;
- the exact quasi-everywhere exceptional set and its integrability;
- the sign conversion from the source potential;
- finite-union closure for the shared polar predicate.

## Formal blockers

- No harmonic-measure or Green-domain API exists in the current project.
- The source theorem must be translated into the project's logPotential
  definition rather than postulated under a one-word balayage name.
- Support on the original K depends on the PT1 outer-boundary inclusion.
