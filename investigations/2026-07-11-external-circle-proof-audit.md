# External-Circle Proof Audit

## Status

inconclusive

## Date

2026-07-11

## Primary Question

Can the exterior-circle construction be promoted from a plausible proof
candidate to a complete proof for every compact `K` with `cap(K)=1` by proving
the whole-measure balayage identity with one quasi-everywhere exceptional set
and checking the exact separator input?

## Read First

- [`atoms/external-circle-capacity-one-theorem.md`](../atoms/external-circle-capacity-one-theorem.md)
- [`atoms/exterior-circle-harmonic-realization.md`](../atoms/exterior-circle-harmonic-realization.md)
- [`atoms/balayage-potential-identity.md`](../atoms/balayage-potential-identity.md)
- [`atoms/universal-harmonic-polynomial-separator.md`](../atoms/universal-harmonic-polynomial-separator.md)
- [`atoms/potential-positivity-implies-mu-zero.md`](../atoms/potential-positivity-implies-mu-zero.md)

## Assumptions and Conventions

- `H=bK` is the filled polynomial hull, `Omega=C\\H`, and
  `g(z)-log|z| -> 0` at infinity.
- `U^sigma(z)=integral log|z-w|d sigma(w)`.
- The intended sweep of a positive exterior measure is the *whole-measure*
  Green balayage onto `partial H`, not an uncountable integration of unrelated
  pointwise quasi-everywhere statements.

## Attempt

1. **Use Green balayage at the measure level.**  Let `lambda` be the positive
   circle measure, and take its exterior Green balayage `beta` onto
   `partial H`.  The Green-potential decomposition is

   `G_Omega lambda=U^beta-U^lambda+integral g(a)d lambda(a)`.

   A Green potential of the *whole* measure has one quasi-continuous zero
   extension to `H`, outside one polar set.  Thus

   `U^beta=U^lambda-integral g d lambda`

   q.e. on `H`.  This directly avoids the invalid operation of integrating a
   separate q.e. assertion for every pole.  Positivity and support follow
   from the regular-exhaustion construction of Green balayage.  The promoted
   reusable statement is
   [`atoms/whole-measure-exterior-balayage.md`](../atoms/whole-measure-exterior-balayage.md).
2. **Circle calculation.**  For
   `P(z)=sum_(n>=1)c_n z^n`, take

   `s(t)=-2 sum_(n>=1)nR^n Re(c_n exp(int))`.

   The interior Fourier series gives
   `integral s(t)log|z-R exp(it)|dt/(2pi)=Re P(z)`.  Fubini with the
   equilibrium measure gives
   `integral s(t)g(R exp(it))dt/(2pi)=integral Re P d omega`.  The constant
   circle density has zero swept potential because both relevant circle means
   equal `log R`.  Hence `M+s`, with `M>||s||_infinity`, is positive and its
   sweep realizes the centered `Re P` q.e. on `H`.
3. **Verify the separator source.**  The TeX source of
   Krishnapur--Lundberg--Ramachandran, arXiv:2503.18270, states that its entire
   function `E` is real on `R`, obeys `E(x)~exp(exp(x))`, and is bounded on
   `{Re w>0, |Im w|>=pi/2}`.  For `H subset D(0,A)`, use
   `E(R+cRz exp(i alpha))` with `cA<1/2`; angular averaging selects an alpha
   with equilibrium average at least `E(R)`.  Its centered negative is at
   least `E(R)-c_1` outside a strip of width `O(1/R)`.  A Taylor polynomial
   on a fixed disk, centered against `omega`, loses at most twice its uniform
   approximation error.  Taking that error below `E(R)/8` proves the stated
   polynomial separator.  No uniform degree estimate is needed.
4. **Assemble.**  The positive swept measure has potential greater than a
   fixed `t>0` outside arbitrarily small area in `H`; polar sets have area
   zero.  The existing local-`L^1` root-counting and exterior-buffer assembly
   then gives `mu(K)=0`.

## Checks and Counterexamples

- **Unit disk:** for `P(z)=z`, `s(t)=-2R cos t`.  Thus
  `(M-2R cos t)dt/(2pi)` is positive for `M>2R`, and the Green-balayage
  formula gives `U^beta=Re z` q.e. on the unit disk.  This checks the sign of
  both the Fourier coefficient and the `-g(a)` normalization.
- **Line segment:** after capacity normalization, a segment has empty
  interior.  The proof uses only its connected exterior and the same
  whole-measure Green balayage theorem; no boundary smoothness enters.  The
  exact one-pole identity with the same `-g(a)` sign is independently recorded
  for a segment in Dubickas--Pritsker, arXiv:1902.08348, (5.18), citing the
  general balayage theorem of Saff--Totik, §II.4.
- **Irregular filled continua:** the only exceptional set is the polar set on
  which the Green potential's zero extension fails.  It is obtained before
  any integration over the exterior circle, so no uncountable union of polar
  sets is used.
- **Normalization:** the root-counting approximation uses
  `(tau(K)/n)log|P_n| -> U^tau`; multiplication by a positive scalar leaves
  the unit lemniscate unchanged.

## Result

tentative argument

The previously unverified steps now have exact formulations and proofs by
standard potential-theory inputs.  In particular, the fixed-polar-set issue
is now avoided altogether in the final proof: discretize the strictly positive
exterior-circle density before sweeping, so that only a finite union of
one-pole polar exceptional sets occurs.  The separator's exact bounded-strip
hypothesis was checked in the cited source.  The resulting
argument is expanded as a human-readable theorem proof in
[`atoms/external-circle-capacity-one-theorem.md`](../atoms/external-circle-capacity-one-theorem.md).
It proves the arbitrary compact capacity-one theorem provided the standard
Green-balayage theorem is accepted in its stated generality.

## Promotion Decision

- Atom created: [`atoms/whole-measure-exterior-balayage.md`](../atoms/whole-measure-exterior-balayage.md).
- Atom created: [`atoms/finite-exterior-circle-realization.md`](../atoms/finite-exterior-circle-realization.md), which is the preferred final route.
- Atom updated: [`atoms/exterior-circle-harmonic-realization.md`](../atoms/exterior-circle-harmonic-realization.md).
- Theorem proof expanded:
  [`atoms/external-circle-capacity-one-theorem.md`](../atoms/external-circle-capacity-one-theorem.md).
- Lean-facing dependency contract added:
  [`index/lean-formalization-map.md`](../index/lean-formalization-map.md).
- Remaining review task: independent verification of the quoted general
  Green-balayage theorem, not discovery of another missing construction.
