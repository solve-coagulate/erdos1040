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

The archived Pritsker paper uses the opposite logarithmic-potential
normalization in its weighted-energy discussion. Its equation (5.11) writes
the balayaged potential as the original potential plus a Green correction.
Converting log(1/|z-w|) to log |z-w| changes both signs and gives the project
formula above. This conversion must appear in the final adapter.

## Draft proof from one-pole balayage

1. Construct harmonic measure omega_a for Omega with pole a. It is a
   probability measure carried by the outer boundary.
2. The outer-boundary inclusion from PT1 puts its support inside K.
3. Apply the one-pole balayage theorem to the logarithmic kernel. It gives a
   polar exceptional set N_a and the displayed identity on H minus N_a.
4. Use the theorem's kernel-integrability clause, or prove local integrability
   directly from compact support and the planar logarithmic singularity, on
   H minus N_a.
5. For finitely many poles a_j, use finite-union closure for polar sets.
   Summing the one-pole identities gives the finite superposition identity
   used by the exterior-circle construction.

## Exact source obligations

Pritsker equation (5.11), together with its harmonic-measure
superposition, is a useful normalization check. Saff--Totik Theorem II.4.4
is the primary one-pole source. The adapter must record:

- whether the theorem is stated on the compact support or the whole filled
  hull;
- whether support is the outer boundary or a regularized boundary;
- the exact quasi-everywhere exceptional set and its integrability;
- the sign conversion from the source potential;
- finite-union closure for the shared polar predicate.

## Formal blockers

- No harmonic-measure or Green-domain API exists in the current project.
- The source theorem must be translated into the project's logPotential
  definition rather than postulated under a one-word balayage name.
- Support on the original K depends on the PT1 outer-boundary inclusion.
