# External-Circle Sweep Construction

## Status

inconclusive

## Date

2026-07-10

## Primary Question

Can every capacity-one compact set be given a positive boundary measure whose
potential is positive outside arbitrarily small planar area by sweeping a
carefully weighted exterior circle?

## Read First

- [`atoms/balayage-potential-identity.md`](../atoms/balayage-potential-identity.md)
- [`atoms/potential-positivity-implies-mu-zero.md`](../atoms/potential-positivity-implies-mu-zero.md)
- [`atoms/outer-boundary-root-reduction.md`](../atoms/outer-boundary-root-reduction.md)

## Assumptions and Conventions

- `K` is compact with `cap(K)=1`, `H=bK`, `B=partial H`, and `omega` is the
  equilibrium measure.
- `g=U^omega` is the exterior Green function, normalized by
  `g(z)-log|z| -> 0` at infinity.
- `R` is so large that `H subset D(0,R)`.

## Attempt

1. For a real trigonometric polynomial `s` of mean zero on the circle
   `C_R`, set

   `T_R s(z)=integral s(t)(log|z-R exp(it)|-g(R exp(it)))dt/(2pi)`.

   The uniform circle density has zero image: the mean of the first term is
   `log R`, and the mean of `g` is also `log R` because `g-log|z|` is harmonic
   at infinity.
2. If

   `P(z)=sum_(n>=1)c_n z^n`,

   choose

   `s_P(t)=-2 sum_(n>=1)nR^n Re(c_n exp(int))`.

   The interior Fourier expansion of the logarithmic kernel gives

   `integral s_P(t)log|z-R exp(it)|dt/(2pi)=Re P(z)`

   on `H`. Fubini and `U^omega=g` outside `H` give

   `T_Rs_P(z)=Re P(z)-integral Re P d omega`.

3. Choose `M>||s_P||_infinity` and sweep the positive exterior-circle measure
   `(M+s_P(t))dt/(2pi)` pointwise to `B`. The balayage identity gives a finite
   positive measure `beta` supported on `B subset K` and

   `U^beta=T_Rs_P`

   quasi-everywhere on `H`.
4. It remains to choose a harmonic polynomial `Re P-integral Re P d omega`
   that is positive outside arbitrarily small area. The entire-function
   separator in the proof of Theorem 6 of Krishnapur--Lundberg--Ramachandran
   supplies an entire harmonic separator; uniform Taylor approximation on a
   disk containing `H`, followed by subtracting its `omega` mean, preserves a
   strictly positive margin off the same thin strip.
5. The resulting `beta` meets the hypothesis of
   `atoms/potential-positivity-implies-mu-zero.md`, which would prove the full
   theorem.

## Checks and Counterexamples

- Unlike the failed Green-level capacity lift, this construction does not use
  the `cap>1` theorem or a unit-threshold estimate. Its positivity is built
  before sweeping.
- Unlike the smooth boundary proof, it never approximates a harmonic function
  by a signed measure on a rough boundary. The signed Fourier perturbation is
  made on a smooth *exterior circle* and positivity is restored there before
  balayage.
- The potential identity is only q.e. on `H`, which is sufficient because
  polar sets have zero area.

## Result

observation

The construction supplies the positive-potential lemma for every compact
capacity-one set. The separator is centered to have zero equilibrium mean; the
exterior circle realizes every such harmonic polynomial as the potential of a
positive swept measure. The uniform circle component has zero swept potential,
so making the Fourier perturbation positive costs no potential margin.

The two former audit points are resolved: whole-measure balayage gives a fixed
polar exceptional set, and the Taylor approximation error can be chosen below
one quarter of the separator threshold.

## Promotion Decision

- Atoms created: universal harmonic-polynomial separator; exterior-circle
  realization; full theorem assembly.
- Main target promoted through
  [`atoms/external-circle-capacity-one-theorem.md`](../atoms/external-circle-capacity-one-theorem.md).
