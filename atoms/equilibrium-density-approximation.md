---
id: "equilibrium-density-approximation"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Equilibrium-Density Approximation of Boundary Charges

## Status

proven

## Evidence type

`conditional-human-assembly`: the result depends on atomic measure
approximation, local logarithmic `L¹` continuity, full-support ball
positivity, bounded restriction densities, and diagonalization. Its
depth-first proof tree is
[`equilibrium-density-approximation-proof-tree.md`](../dependency-proofs/local-analytic/equilibrium-density-approximation-proof-tree.md).

## Statement

Let `S` be a compact set, let `omega` be a finite positive measure with
`supp(omega)=S`, and let `theta` be a finite signed measure on `S`. For every
disk `D_R`, there are real functions `s_n in L^infinity(omega)` such that

`U^(s_n omega) -> U^theta in L^1(D_R)`.

## Source

- Independent consequence of local `L^1` continuity of logarithmic kernels;
  see
  [`investigations/2026-07-10-zero-area-boundary-extension.md`](../investigations/2026-07-10-zero-area-boundary-extension.md).

## Dependencies

- continuity of `a -> log|.-a|` into `L^1(D_R)`
- finite atomic approximation of finite signed measures

## Notes

First approximate `theta` in potential-`L^1` by a finite signed atomic
measure `sum_j c_j delta_(a_j)`. For each `a_j`, positivity of `omega` on
every ball about `a_j` gives a normalized restriction

`omega|_(B(a_j,r))/omega(B(a_j,r))`.

As `r` tends to zero, its potential converges in `L^1(D_R)` to that of
`delta_(a_j)`. A finite signed combination of these normalized restrictions
has a bounded density relative to `omega`. Diagonalizing proves the claim.

No uniform bound on `||s_n||_infinity` is asserted or needed: each individual
approximant can be made positive after adding a sufficiently large multiple
of equilibrium measure.
