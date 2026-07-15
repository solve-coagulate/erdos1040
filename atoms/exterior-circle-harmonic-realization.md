---
id: "exterior-circle-harmonic-realization"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Exterior-Circle Harmonic Realization by Positive Balayage

## Status

proven

## Evidence type

`conditional-human-assembly`: the finite-circle construction is tracked by
[`finite-exterior-circle-proof-tree.md`](../dependency-proofs/local-analytic/finite-exterior-circle-proof-tree.md);
the alternative whole-measure route remains source-dependent.

## Statement

Let `K` be compact with `cap(K)=1`, let `H=bK`, let `omega` be its equilibrium
measure, and choose `R` with `H subset D(0,R)`. Let

`P(z)=sum_(n=1)^N c_n z^n`

be a complex polynomial without constant term. Then there is a finite positive
measure `beta` supported on `partial H subset K` such that, quasi-everywhere on
`H`,

`U^beta(z)=Re P(z)-integral Re P d omega`.

## Source

- Independent exterior-circle balayage construction; full calculation in
  [`investigations/2026-07-10-external-circle-sweep.md`](../investigations/2026-07-10-external-circle-sweep.md).

## Dependencies

- exterior Green function `g=U^omega`
- [`atoms/whole-measure-exterior-balayage.md`](whole-measure-exterior-balayage.md)
- [`atoms/finite-exterior-circle-realization.md`](finite-exterior-circle-realization.md)
- Fourier expansion of `log|z-R exp(it)|` for `|z|<R`

## Notes

Put

`s(t)=-2 sum_(n=1)^N nR^n Re(c_n exp(int))`.

It has mean zero. The circle-kernel expansion gives

`integral s(t)log|z-R exp(it)|dt/(2pi)=Re P(z)`

for `z in H`. Fubini and `U^omega(Re(it)R)=g(Re(it)R)` give

`integral s(t)g(R exp(it))dt/(2pi)=integral Re P d omega`.

Take `M>||s||_infinity` and let `mu=(M+s(t))dt/(2pi)` on `C_R`. Let `beta` be
the exterior Green balayage of the whole positive measure `mu` onto `H`. The
swept measure is positive and supported on `partial H subset K`. The
whole-measure balayage theorem gives, on `H` quasi-everywhere,

`U^beta=integral (M+s(t))(log|z-R exp(it)|-g(R exp(it)))dt/(2pi)`.

The `M` term is zero: both circle means equal `log R`. The `s` term is the
displayed target potential. Applying the whole-measure theorem, rather than
integrating one-pole identities, supplies one polar exceptional set.

For a formulation avoiding this whole-measure input entirely, use
[`atoms/finite-exterior-circle-realization.md`](finite-exterior-circle-realization.md).
It approximates the circle measure by finitely many positive atoms before
sweeping, so only a finite union of one-pole polar exceptional sets occurs.
