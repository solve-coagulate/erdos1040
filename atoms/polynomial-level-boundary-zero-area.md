---
id: "polynomial-level-boundary-zero-area"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Polynomial Lemniscate Boundary Has Zero Area

## Status

proven

## Evidence type

`conditional-human-assembly`: the real-algebraic argument is complete at the
composite level, but its polynomial-coercivity, section-nullness,
measurability, and Fubini leaves still require independent checks. The
depth-first proof tree is
[`polynomial-level-boundary-proof-tree.md`](../dependency-proofs/local-analytic/polynomial-level-boundary-proof-tree.md).

## Statement

If `p` is a nonconstant complex polynomial and `r>0`, then

`area({z:|p(z)|=r})=0`.

Consequently,

`area({z:|p(z)|<r})=area({z:|p(z)|<=r})`.

## Source

- Elementary real-algebraic zero-set argument.

## Dependencies

- Fubini's theorem
- a nonzero one-variable real polynomial has finitely many roots

## Proof

Write `z=x+iy` and

`Q(x,y)=|p(x+iy)|^2-r^2`.

This is a real polynomial.  It is not identically zero: otherwise the
nonconstant holomorphic polynomial `p` would have constant modulus on the
plane, contradicting the maximum-modulus principle (or the fact that
`|p(z)|->infinity` as `|z|->infinity`).

Write `Q(x,y)=sum_(j=0)^d q_j(x)y^j` with real polynomials `q_j`, and choose
an index `j` for which `q_j` is nonzero.  The exceptional set
`Z={x:q_j(x)=0}` is finite.  For every `x` outside `Z`, the polynomial
`Q(x,.)` is nonzero and has only finitely many real roots.  Thus its zero set
on that vertical line has one-dimensional measure zero.  Fubini gives
`area({Q=0})=0`; the finitely many exceptional vertical lines also have area
zero.  This is exactly the first assertion, and the second follows by
splitting the closed sublevel set into the strict sublevel set and its
boundary.

## Notes

This removes the only strict-versus-nonstrict sublevel-set conversion in the
root-counting endgame.
