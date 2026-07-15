---
id: "external-circle-capacity-one-theorem"
package: "core"
kind: "research"
status: "needs-check"
depends_on: []
history: [{"status": "needs-check", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# External-Circle Proof of the Capacity-One Theorem

## Status

needs-check

## Evidence type

`conditional-human-assembly`: this is an end-to-end assembly, not a checked
unconditional theorem. Its dependencies carry the individual source and leaf
blockers.

## Statement

For every compact set `K subset C` with `cap(K)=1`,

`mu(K)=0`.

## Source

- New construction combining the universal harmonic-polynomial separator with
  exterior-circle balayage. Full assembly in
  [`investigations/2026-07-10-external-circle-sweep.md`](../investigations/2026-07-10-external-circle-sweep.md).

## Dependencies

- [`atoms/outer-boundary-root-reduction.md`](outer-boundary-root-reduction.md)
- [`atoms/universal-harmonic-polynomial-separator.md`](universal-harmonic-polynomial-separator.md)
- [`atoms/exterior-circle-harmonic-realization.md`](exterior-circle-harmonic-realization.md)
- [`atoms/potential-positivity-implies-mu-zero.md`](potential-positivity-implies-mu-zero.md)

## Imported Potential-Theory Facts

The proof uses the following results in the capacity-one specializations
stated below.  The assembly is a conditional proof candidate until each
interface has been independently checked against its source.

1. **Equilibrium/Green theorem.**  If `H` is compact, filled, and has
   `cap(H)=1`, its equilibrium probability measure `omega` satisfies
   `U^omega=0` quasi-everywhere on `H`; on `Omega=C\H`, `U^omega` is the
   Green function `g` with pole at infinity and
   `g(z)-log|z|->0`.  This is Frostman's theorem together with the standard
   equilibrium-potential/Green-function identity; see E. B. Saff,
   *Logarithmic Potential Theory with Applications to Approximation Theory*,
   Theorem 1.12 and the following Green-function discussion,
   arXiv:1010.3760.
2. **One-pole exterior Green balayage.**  For `a in Omega`, harmonic measure
   `omega_a` is a positive probability measure supported on `partial H` and
   satisfies `U^(omega_a)(z)=log|z-a|-g(a)` quasi-everywhere on `H`; see
   [`atoms/balayage-potential-identity.md`](balayage-potential-identity.md).
   This is the one-pole form of Saff--Totik, Theorem II.4.4, p. 115, also
   stated in Pritsker, arXiv:math/0101166, equation (5.11).  The proof below
   uses only finitely many poles, so its exceptional set is a finite union of
   polar sets.
3. **Entire separator.**  Krishnapur--Lundberg--Ramachandran,
   arXiv:2503.18270, immediately before (7) and in the proof of their Theorem
   6, state an entire `E`, real on `R`, with `E(x)~exp(exp(x))` and
   `|E(w)|<=c_1` on `{Re w>0, |Im w|>=pi/2}`.  Only these two displayed
   properties are used below.
4. **Polar sets have planar area zero.**  A polar set is contained in the
   `-infinity` set of a nonconstant subharmonic function and therefore has
   two-dimensional Lebesgue measure zero; see Ransford, *Potential Theory in
   the Complex Plane*, §3.5.

These inputs are deliberately separated from the elementary Fourier,
measure, and `L^1` arguments below.  They are the principal imported targets
for a future Lean development.

## Detailed Proof

Fix `epsilon>0` and put `delta=epsilon/32`.  We prove that
`mu(K)<epsilon`; since `epsilon` is arbitrary, this proves the theorem.
Throughout, “quasi-everywhere on a set” means “outside a polar subset of that
set.”  Imported Fact 4 converts every such exceptional set to a planar
null set before an area estimate is taken.

### 1. Hull reduction and conventions

Put `H=bK`.  The filled-hull facts in
[`atoms/outer-boundary-root-reduction.md`](outer-boundary-root-reduction.md)
give

`cap(H)=cap(K)=1` and `partial H subset K`.

Let `omega` and `g` be as in Imported Fact 1.  Since `H` is compact, choose
`A>0` with `H subset D(0,A)`.

### 2. A centered harmonic polynomial positive off small area

Choose `c>0` with `cA<1/2`.  For a large real parameter `T` and
`alpha in [0,2pi)`, define

`v_alpha(z)=Re E(T+cT z exp(i alpha))`, for `z in H`.

Because an entire function real on `R` has real Taylor coefficients, angular
averaging kills every positive power of `exp(i alpha)`.  Hence

`integral_0^(2pi) integral_H v_alpha d omega d alpha/(2pi)=E(T)`.

Choose `alpha` for which `m=integral_H v_alpha d omega>=E(T)`, and put

`h_T(z)=m-v_alpha(z)`.

Then `integral_H h_T d omega=0`.  If `h_T(z)<=E(T)/4`, then

`Re E(T+cT z exp(i alpha))>=m-E(T)/4>=3E(T)/4`.

For large `T`, this exceeds `c_1`.  Since
`Re(T+cT z exp(i alpha))>=T(1-cA)>0`, the bounded-strip property of `E`
forces

`|Im(z exp(i alpha))|<pi/(2cT)`.

Thus `{z in H:h_T(z)<=E(T)/4}` lies in the intersection of `D(0,A)` with a
strip of width `pi/(cT)`, whose area tends to zero as `T->infinity`.  Choose
`T` so that this area is less than `delta`.

The entire function `z |-> -E(T+cT z exp(i alpha))` has a Taylor polynomial
`Q` with

`sup_(D(0,A)) |Q(z)+E(T+cT z exp(i alpha))|<E(T)/16`.

Let

`q(z)=Re Q(z)-integral_H Re Q d omega`.

Centering costs at most a second copy of the uniform error, so
`|q-h_T|<E(T)/8` on `H`.  Therefore

`{z in H:q(z)<=E(T)/8} subset {z in H:h_T(z)<=E(T)/4}`.

Replace `Q` by `P=Q-Q(0)`.  This removes its constant term and does not alter
the centered real part `q`.  We have proved

`area(S)<delta`, where

`S={z in H:Re P(z)-integral Re P d omega<=t}`,

where `t=E(T)/8>0`.

### 3. Realize that polynomial by a positive boundary measure

Choose `R>A`.  Write `P(z)=sum_(n=1)^N c_n z^n` and set

`s(theta)=-2 sum_(n=1)^N n R^n Re(c_n exp(i n theta))`.

The Fourier expansion, valid for `|z|<R`, is

`log|z-R exp(i theta)|=log R-Re sum_(n>=1) z^n exp(-i n theta)/(nR^n)`.

Termwise integration (the sum defining `s` is finite) gives

`integral s(theta)log|z-R exp(i theta)|d theta/(2pi)=Re P(z)`.

Since the circle is a positive distance from `H`, Fubini applies to the
bounded kernel.  Using `g(a)=U^omega(a)` on the circle gives

`integral s(theta)g(R exp(i theta))d theta/(2pi)=integral Re P d omega`.

Choose `M>||s||_infinity` and put

`d lambda(R exp(i theta))=(M+s(theta))d theta/(2pi)`.

This is a finite positive measure supported on the exterior circle.  Put

`F(z,a)=log|z-a|-g(a)` for `z in H` and `a in C_R`.

It is continuous on the compact product `H x C_R`.  The preceding Fourier
calculation says that `integral F(z,a)d lambda(a)=q(z)`: the `s` term gives
`q`, while the `M` term is zero because both circle means are `log R`.

Choose a finite partition of `C_R` into arcs `I_j` and points `a_j in I_j`
such that replacing `a` by `a_j` in `F(z,a)` changes it by less than
`t/(2 lambda(C_R))`, uniformly in `z in H` and `a in I_j`.  Set

`w_j=lambda(I_j)` and `lambda_0=sum_j w_j delta_(a_j)`.

Then `w_j>0` and

`sup_(z in H)|integral F(z,a)d lambda_0(a)-q(z)|<t/2`.

For every `j`, Imported Fact 2 gives a positive probability measure
`omega_(a_j)` on `partial H`.  Let

`beta=sum_j w_j omega_(a_j)`.

It is a finite positive measure supported on `partial H subset K`.  Outside
the finite union of the corresponding polar exceptional sets,

`U^beta(z)=integral F(z,a)d lambda_0(a)`.

Let `N` be the finite union of the one-pole polar exceptional sets.  On
`H\(S union N)`, one has `q(z)>t` and
`|U^beta(z)-q(z)|<t/2`, hence `U^beta(z)>t/2>0`.  Thus

`{z in H:U^beta(z)<=0} subset S union N`.

The set `N` is polar and has area zero by Imported Fact 4, whereas
`area(S)<delta` by §2. Therefore

`area({z in H:U^beta(z)<=0})<delta`.

### 4. Convert positive potential into root polynomials

For completeness, apply the conditional conversion directly.  Choose, by the
preceding step, a positive measure `nu` on `K` with

`area({z in H:U^nu(z)<=0})<delta`.

The measurable sets `{z in H:U^nu(z)<=1/m}` decrease to
`{z in H:U^nu(z)<=0}`.  Continuity from above of planar measure on the finite
area set `H` gives an integer `m` with

`area({z in H:mU^nu(z)<=1})<2delta`.

Choose `R_0>A+1`.  Apply the exterior-buffer lemma to the measure `m nu`,
the disk `D(0,R_0)`, exceptional-area budget `delta`, and margin `L=1`.  It
gives `B>0` and `E_out subset D(0,R_0)\H` of area less than `delta` such that

`U^(m nu+B omega)>1` on `(D(0,R_0)\H)\E_out`.

Put `tau=m nu+B omega`.  On `H`, outside a polar set,
`U^tau=mU^nu`, by Frostman's equality.  It follows that

`area({z in D(0,R_0):U^tau(z)<=1})<3delta`.

By root-counting approximation, there are monic polynomials
`p_n(z)=product_(j=1)^n(z-a_(n,j))`, all `a_(n,j) in K`, for which

`v_n=(tau(K)/n)log|p_n| -> U^tau` in `L^1(D(0,R_0))`.

Area transfer at threshold `1` yields, for all sufficiently large `n`,

`area({z in D(0,R_0):v_n(z)<=0})<4delta`.

Because `tau(K)/n>0`, this is `{|p_n|<=1}`.  Every root is in `D(0,A)`, so
for `|z|>=R_0>A+1`, every factor satisfies `|z-a_(n,j)|>1`; hence
`{|p_n|<=1}` is contained in `D(0,R_0)`.  Finally,
[`atoms/polynomial-level-boundary-zero-area.md`](polynomial-level-boundary-zero-area.md)
identifies the area of this closed sublevel set with the strict lemniscate
area in the definition of `mu(K)`.  Thus

`mu(K)<=4delta<epsilon`.

This completes the proof.

## Formalization Map

The proof separates into modules with no informal cross-over:

| Module | Required formal objects/results |
| --- | --- |
| Hull reduction | polynomial hull, capacity invariance, maximum modulus |
| Separator | entire functions, circle averaging, strip-area estimate, Taylor approximation |
| Circle realization | Fourier series of the logarithmic kernel, Bochner/Tonelli integral |
| Balayage | Green domains, one-pole harmonic measure, finite polar unions |
| Endgame | local `L^1`, finite-measure continuity from above, Chebyshev, rational empirical measures |

The only genuinely large imported analytic modules are the equilibrium/Green
theory, one-pole balayage, and the Nazarov--Polterovich--Sodin entire
function. Every remaining implication is expanded above into elementary
measure, Fourier, or polynomial arguments.  The exact prospective Lean
interfaces and development order are in
[`index/lean-formalization-map.md`](../index/lean-formalization-map.md).

## Notes

Let `H=bK` and let `omega` be its equilibrium measure. Given `epsilon>0`, the
separator atom supplies a polynomial `P` and `t>0` for which

`h(z)=Re P(z)-integral Re P d omega`

is greater than `t` outside a subset of `H` of area less than `epsilon`. The
exterior-circle realization supplies a finite positive measure `beta` on
`partial H subset K` with `U^beta=h` quasi-everywhere on `H`. Polar sets have
zero area, so

`area({z in H:U^beta(z)<=0})<epsilon`.

Thus the positive-potential conditional theorem applies and yields `mu(K)=0`.

The sign check is transparent on the disk: choosing `P(z)=z` gives the circle
density `M-2R cos(t)` and the swept potential `Re z`. In general, the Fourier
calculation and the Green identity in the realization atom give the identical
normalization. Whole-measure balayage supplies one polar exceptional set,
which has zero area.
