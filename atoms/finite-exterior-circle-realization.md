---
id: "finite-exterior-circle-realization"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Finite Exterior-Circle Harmonic Realization

## Status

proven

## Evidence type

`conditional-human-assembly`: the finite discretization is explicit, but the
Fourier expansion, compact-product continuity, A11/A12 one-pole source atom,
and A5 finite-union atom remain separate dependencies. Its depth-first proof
tree is [`finite-exterior-circle-proof-tree.md`](../dependency-proofs/local-analytic/finite-exterior-circle-proof-tree.md).

## Statement

Let `K` be compact with `cap(K)=1`, let `H=bK`, and let `omega` be its
equilibrium measure.  For every complex polynomial `P` without a constant
term and every `eta>0`, there is a finite positive measure

`beta=sum_(j=1)^J w_j omega_(a_j)`

supported on `partial H subset K`, where `a_j` lie on one circle strictly
outside `H`, `w_j>0`, and `omega_(a_j)` is exterior harmonic measure with
pole `a_j`, such that, quasi-everywhere on `H`,

`|U^beta(z)-(Re P(z)-integral Re P d omega)|<eta`.

## Source

- Finite discretization of the positive exterior-circle construction in
  [`atoms/exterior-circle-harmonic-realization.md`](exterior-circle-harmonic-realization.md).
- The one-pole sweep identity is standard balayage; see I. E. Pritsker,
  *Small polynomials with integer coefficients*, arXiv:math/0101166,
  equation (5.11), citing Saff--Totik, Theorem II.4.4.

## Dependencies

- [`atoms/balayage-potential-identity.md`](balayage-potential-identity.md)
- uniform continuity on a compact product
- finite partition of a circle
- Fourier expansion of `log|z-R exp(it)|`

## Proof

Choose `R` with `H subset D(0,R)`.  With

`P(z)=sum_(n=1)^N c_n z^n`,

put

`s(t)=-2 sum_(n=1)^N nR^n Re(c_n exp(int))`.

As in the continuous exterior-circle calculation,

`integral s(t)(log|z-R exp(it)|-g(R exp(it)))dt/(2pi)`

equals `q(z)=Re P(z)-integral Re P d omega` on `H`.  Choose
`M>||s||_infinity` and let `lambda` be the positive circle measure with
density `(M+s(t))dt/(2pi)`.  Its continuous sweep transform is also `q`,
because the constant-density transform is zero.

For `a` on the circle and `z in H`, put

`F(z,a)=log|z-a|-g(a)`.

The two compact sets are a positive distance apart, so `F` is continuous on
their product.  Partition the circle into finitely many arcs `I_j` and choose
`a_j in I_j` such that

`sup_(z in H, a in I_j)|F(z,a)-F(z,a_j)|<eta/lambda(C_R)`.

Set `w_j=lambda(I_j)` and `lambda_0=sum_j w_j delta_(a_j)`.  Then every
`w_j` is positive (the density is bounded below by `M-||s||_infinity>0`) and

`sup_(z in H)|integral F(z,a)d lambda_0(a)-q(z)|<eta`.

For each `j`, the one-pole balayage identity gives a positive probability
measure `omega_(a_j)` supported on `partial H` with

`U^(omega_(a_j))(z)=F(z,a_j)`

outside a polar set `N_j`.  Let `beta=sum_j w_j omega_(a_j)`.  It is finite,
positive, and supported on `partial H subset K`.  On
`H\(union_j N_j)`, linearity of the finite sum gives

`U^beta(z)=integral F(z,a)d lambda_0(a)`.

The exceptional union is finite and hence polar, and the preceding uniform
estimate proves the statement.

## Notes

This version does not need a whole-measure balayage theorem.  It reduces the
q.e. bookkeeping to a finite union of one-pole exceptional sets and is the
preferred formulation for formalization.
