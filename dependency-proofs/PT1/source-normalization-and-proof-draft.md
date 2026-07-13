# PT1 equilibrium and Green theory: source-normalized draft

## Status

needs-check: the mathematics is standard potential theory, but the Lean
implementation still requires capacity, filled-hull, measure, and
subharmonic-function infrastructure.

## Conventions

For a finite positive measure mu, use

    U^mu(z) = integral log |z-w| d mu(w).

This is the negative of the common log(1/|z-w|) convention. For a compact
nonpolar K, the general Frostman constant is

    U^(omega_K) = log cap(K) quasi-everywhere on K,

and outside the filled hull

    U^(omega_K)(z) = log cap(K) + g_K(z).

At capacity one these become the exact Lean identities U^(omega_K) = 0
quasi-everywhere on the filled hull and U^(omega_K) = g_K in the exterior.

## Draft proof of the interface fields

1. Define H(K) as K together with all bounded components of its complement.
   Compactness follows from compactness of K and boundedness of the bounded
   complementary components. A boundary point of a bounded complementary
   component cannot lie in the open complement of K, giving frontier H(K)
   contained in K.
2. Define logarithmic capacity through the Robin constant. Filling does not
   change the admissible logarithmic energy, hence cap(H(K)) = cap(K).
3. Apply the equilibrium-measure existence theorem to H(K). The equilibrium
   measure is carried by the outer boundary of H(K), hence by K, and has
   total mass one.
4. Apply Frostman's theorem with the sign conversion above. Capacity one gives
   the zero quasi-everywhere potential identity.
5. Define the exterior Green function by the equilibrium potential on the
   exterior. Standard Green-function theory gives positivity, continuity, and
   the logarithmic asymptotic at infinity.
6. Local logarithmic-kernel integrability gives the selected
   exceptional-set integrability field used by the finite-disk buffer.

## Exact source obligations

The Saff source must be checked for nonpolar versus capacity-one hypotheses,
whether support is stated on K or on the outer boundary of the filled hull,
the sign convention, and the exact quasi-everywhere domain. The hull lemma
bridges only the support location; the other conversions must be explicit.

## Formal blockers

- No project-local logarithmic-capacity or filled-hull theory exists yet.
- Equilibrium-measure existence and Frostman's theorem are not Lean imports.
- Green positivity and continuity require genuine potential theory, not
  totalized defaults.
