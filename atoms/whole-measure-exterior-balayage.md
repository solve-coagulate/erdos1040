---
id: "whole-measure-exterior-balayage"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Whole-Measure Exterior Green Balayage

## Status

proven

## Evidence type

`source-required composite`: the human argument depends on a general
whole-measure Green-balayage theorem, fixed exceptional-set semantics, and
extended-real conversion. Its depth-first proof tree is
[`whole-measure-balayage-proof-tree.md`](../dependency-proofs/local-analytic/whole-measure-balayage-proof-tree.md).

## Statement

Let `H` be a compact nonpolar set with connected complement
`Omega=C\H`, and suppose `cap(H)=1`.  Let `g` be the Green function of
`Omega` with pole at infinity, normalized by `g(z)-log|z| -> 0`.  If `lambda`
is a finite positive measure with compact support in `Omega`, then its
exterior Green balayage `beta` onto `partial H` is a finite positive measure
supported on `partial H`, and

`U^beta(z)=U^lambda(z)-integral g(a)d lambda(a)`

quasi-everywhere on `H`.

Equivalently, if `omega_a` denotes harmonic measure for `Omega` with pole
`a`, then `beta=integral omega_a d lambda(a)`.  The exceptional set in the
displayed identity is one polar set depending on `lambda`, not a union of
pointwise exceptional sets indexed by `a`.

## Source

- Standard Green-balayage theorem for a Greenian planar domain, specialized
  to the unbounded component and logarithmic kernel.
- E. B. Saff and V. Totik, *Logarithmic Potentials with External Fields*,
  Springer, 1997, Theorem II.4.4, p. 115.
- I. E. Pritsker, *Small polynomials with integer coefficients*, J. Analyse
  Math. 96 (2005), equation (5.11), arXiv:math/0101166.  It explicitly
  records that exterior balayage is positive, mass preserving, supported on
  the target, expressible as a superposition of harmonic measures, and obeys
  the q.e. potential formula cited from Saff--Totik.  Pritsker uses
  `log(1/|z-a|)`, so his additive `+ integral g d lambda` becomes the
  displayed subtractive constant under this library's `log|z-a|` convention.
- Audited in
  [`investigations/2026-07-11-external-circle-proof-audit.md`](../investigations/2026-07-11-external-circle-proof-audit.md).

## Dependencies

- Green function and harmonic measure on a Greenian domain
- Green balayage of a finite positive measure
- quasi-everywhere boundary vanishing of a Green potential

## Proof

For one pole `a in Omega`, Green balayage gives the harmonic-measure measure
`omega_a` on `partial H`.  With the positive Green kernel normalized to have
limit `g(a)` at infinity, its Green decomposition is

`G_Omega(z,a)=U^(omega_a)(z)-log|z-a|+g(a)`.

The Green kernel vanishes quasi-everywhere on `H`; hence

`U^(omega_a)(z)=log|z-a|-g(a)`

there.  This is the usual harmonic-measure/logarithmic-potential reciprocity.

For a whole positive measure `lambda`, do **not** integrate these pointwise
q.e. assertions.  Instead apply Green balayage directly to `lambda` (or take
a regular exhaustion of `Omega` and pass to the monotone Green potentials).
It yields a positive boundary measure `beta` and the Green-potential identity

`G_Omega lambda=U^beta-U^lambda+integral g(a)d lambda(a)`.

The left side has one quasi-continuous zero extension to `H`, vanishing off a
polar set.  Restricting this one identity to that set's complement proves the
statement.  The regular-exhaustion construction also gives
`beta=integral omega_a d lambda(a)`, positivity, finiteness, and support on
`partial H` simultaneously.

The formulation is essential: a separate exceptional set for every pole
cannot be integrated safely.  The Green potential of the *whole* measure
provides the required fixed polar exceptional set.

The cited Pritsker passage verifies all four features needed by the
external-circle construction in one place: the sweep is positive, preserves
mass, has the required boundary support, and has a single q.e. potential
identity.  Thus there is no hidden sign or “mass at infinity” adjustment in
the present two-dimensional logarithmic setting.

## Notes

For a filled polynomial hull `H=bK`, `partial H subset K`; thus this sweep is
root-compatible.  When `lambda` is supported on a circle strictly surrounding
`H`, both `U^lambda` and `g` are continuous in a neighborhood of `H`, so the
right-hand side is a well-defined harmonic function there.
