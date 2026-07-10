# Zero-Area Boundary Extension

## Status

inconclusive

## Date

2026-07-10

## Primary Question

Can the smooth capacity-one proof be extended to a filled hull that is the
closure of its interior and has zero-area outer boundary, without boundary
smoothness?

## Read First

- [`atoms/smooth-capacity-one-theorem.md`](../atoms/smooth-capacity-one-theorem.md)
- [`atoms/outer-boundary-root-reduction.md`](../atoms/outer-boundary-root-reduction.md)
- [`atoms/root-counting-approximation.md`](../atoms/root-counting-approximation.md)
- [`atoms/equilibrium-density-separator-implies-mu-zero.md`](../atoms/equilibrium-density-separator-implies-mu-zero.md)

## Assumptions and Conventions

- `H=closure(Omega)=bK` has capacity one, `B=partial H`,
  `area(B)=0`, and the equilibrium measure `omega` has support `B`.
- Logarithmic potentials use `U^sigma(z)=integral log|z-a|d sigma(a)`.

## Attempt

1. **Universal separator.** The proof of Theorem 6 in
   Krishnapur--Lundberg--Ramachandran uses an entire function `E` such that,
   after choosing a direction and subtracting its `omega` average,

   `u_R(z)=-Re E(R+cR z e^(i alpha))+integral Re E(R+cR w e^(i alpha))d omega(w)`

   is harmonic near `H`, has zero `omega` mean, and exceeds a positive
   threshold outside a strip of width `O(1/R)`. Here `c>0` is chosen from a
   bound for `H`, ensuring the real part of the argument of `E` stays positive.
   Thus its low sublevel set has arbitrarily small area in `H`.
2. **Boundary duality—conditional step.** For `a in Omega`, let
   `f_a(x)=log|x-a|` on `B`. If a signed boundary measure `sigma` annihilates
   all `f_a`, then `U^sigma=0` on `Omega`. The needed boundary single-layer
   uniqueness assertion is that this forces `sigma=c omega`. Under that
   assertion, Hahn--Banach shows that the uniform closure of the real span of
   the `f_a` is precisely the continuous boundary functions of zero `omega`
   mean.
3. **Interior balayage.** Approximate `u_R|B` uniformly by
   `sum c_j f_(a_j)`. Sweep `delta_(a_j)` from its component of `Omega` to
   its boundary. The resulting boundary potential has the same boundary data
   quasi-everywhere and is harmonic inside. The q.e. maximum principle gives
   a signed boundary measure `theta` with `U^theta` uniformly close to `u_R`
   on `Omega`.
4. **Replace signed charge by a bounded equilibrium density.** Because
   `supp(omega)=B`, approximate each boundary point mass in `theta` by the
   normalized restriction of `omega` to a shrinking boundary ball. Local
   `L^1` continuity of logarithmic kernels gives bounded real densities
   `s_n` with `U^(s_n omega)->U^theta` in `L^1` on a disk containing `H`.
5. **Positivity and conclusion.** Choose one density close enough that its
   potential is positive off an arbitrarily small subset of `Omega`; add
   `M omega` to make the measure positive, which leaves its potential
   unchanged almost everywhere on `H`. The zero-area boundary contributes
   nothing. The proved positive-potential reduction then gives `mu(K)=0`.

## Checks and Counterexamples

- This avoids the two `C^2` inputs that fail for rough boundaries: arclength
  densities and an area-small boundary collar. The only area collar needed is
  the boundary itself, assumed null.
- The argument requires `supp(omega)=B` in the density-replacement step. It
  does not assert that every rough hull has this property.
- The q.e. maximum and balayage steps must be checked component by component
  when `Omega` is disconnected.
- The earlier attempt to deduce boundary single-layer uniqueness merely from
  zero interior potential was not retained: arbitrary signed boundary
  potentials need not have the continuity needed to transfer that identity to
  the exterior. This is now an explicit open input, not a proved transition.

## Result

conjecture

Subject to the cited entire-function separator, the standard q.e. balayage
maximum principle, and boundary single-layer uniqueness, the theorem holds
for zero-area, full-support filled boundaries. This would strictly extend the
published `C^2` class whenever the stated hypotheses are met.

## Promotion Decision

- Atoms created: [`atoms/boundary-balayage-approximation.md`](../atoms/boundary-balayage-approximation.md), [`atoms/equilibrium-density-approximation.md`](../atoms/equilibrium-density-approximation.md), and [`atoms/zero-area-full-support-hull-theorem.md`](../atoms/zero-area-full-support-hull-theorem.md).
- Open question created: boundary single-layer uniqueness.
- Exact blocker: establish or refute boundary single-layer uniqueness for
  rough outer boundaries; also validate the separator normalization.
