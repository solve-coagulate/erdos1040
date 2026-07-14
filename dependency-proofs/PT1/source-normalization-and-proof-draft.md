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
3. Apply the equilibrium-measure existence theorem directly to H(K), not to
   K followed by a continuation argument. Filling preserves capacity, so
   cap(H(K))=cap(K)>0. The equilibrium measure of H(K) is carried by its outer
   boundary, hence by K, and has total mass one. Use this measure as the PT1
   equilibrium measure associated with K.
4. Apply Frostman's theorem to H(K) with the sign conversion above. Capacity
   one gives the zero quasi-everywhere potential identity on the whole filled
   hull immediately.
5. Define the exterior Green function by the equilibrium potential on the
   exterior. Standard Green-function theory gives positivity, continuity, and
   the logarithmic asymptotic at infinity.
6. Local logarithmic-kernel integrability gives the selected
   exceptional-set integrability field used by the finite-disk buffer.

## Exact source obligations

The archived Saff source gives the following concrete anchors:

- Definition 1.8 defines `cap(E)=exp(-V_E)` in the source convention
  `U=∫log(1/|z-t|)dμ(t)`;
- Theorem 1.9 identifies capacity with the transfinite diameter and the
  discussion immediately after it states that the equilibrium measure is
  supported on the outer boundary;
- Theorem 1.12 (Frostman's theorem) states `U^{ω_E}=V_E` q.e. on `E`;
- Definition 3.4 and equation (3.1) define the Green function by
  `g_Ω=V_E-U^{ω_E}`, and the following paragraph states strict positivity in
  the unbounded component and the asymptotic normalization.

With the project's convention `U_project=-U_source`, Theorem 1.12 becomes
`U_project=log cap(E)` q.e., and (3.1) becomes
`U_project=log cap(E)+g_Ω`. The hull lemma still has to transfer the outer
boundary support to the original `K`; it does not justify changing the source
exceptional set or the potential convention.

The source's statement is on the compact `E`; choose `E=H(K)` in the adapter.
Then the filled-hull version required by the PT1 field is the source theorem
itself, while `frontier(H(K)) ⊆ K` transfers support back to the original set.
No separate continuation across bounded complementary components is needed.

## Formal blockers

- No project-local logarithmic-capacity or filled-hull theory exists yet.
- Equilibrium-measure existence and Frostman's theorem are not Lean imports.
- Green positivity and continuity require genuine potential theory, not
  totalized defaults.
