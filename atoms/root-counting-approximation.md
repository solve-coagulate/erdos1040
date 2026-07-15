---
id: "root-counting-approximation"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Root-Counting Approximation

## Status

proven

## Evidence type

`conditional-human-assembly`: the composite argument is written, but its
lower-level logarithmic-kernel and empirical-measure leaves are not yet all
individually checked. The depth-first proof tree is
[`root-counting-proof-tree.md`](../dependency-proofs/local-analytic/root-counting-proof-tree.md).

## Statement

Let `tau` be a finite positive Borel measure of positive total mass supported
on compact `K subset C`. For every `R>0`, there are integers `n` tending to
infinity and multisets `A_n={a_(n,1),...,a_(n,n)} subset K` such that, with

`P_n(z)=product_(j=1)^n(z-a_(n,j))` and `M_n=n/tau(K)`, one has

`M_n^(-1) log|P_n| -> U^tau` in `L^1(D(0,R),dA)`.

## Source

- Source: long LaTeX note (see `index/source-bibliography.md`)

## Dependencies

- translation continuity in `L^1`
- finite rational approximation of probability vectors
- Fubini/Tonelli for the locally integrable logarithmic kernel

## Notes

Put `mu=tau/tau(K)` and view `F(a)=log|.-a|` as an `L^1(D(0,R))`-valued map.
It is continuous: after truncating `log|z|` outside a disk containing every
`D(0,R)-a` with `a in K`, this follows from continuity of translations in
`L^1(C)`. Compactness of `K` makes `F` uniformly continuous.

Partition `K` into finitely many Borel cells on which `F` has arbitrarily
small oscillation, replace the cell masses of `mu` by rational numbers with a
common denominator `n`, and repeat one representative of each cell according
to its numerator. The resulting empirical probability measure `mu_n`
satisfies `U^(mu_n)->U^mu` in `L^1(D(0,R))`. Since
`M_n^(-1) log|P_n|=tau(K)U^(mu_n)`, the stated conclusion follows.

This proof is independent of boundary regularity and is suitable for direct
formalization after developing the standard measure-theoretic and `L^1`
translation lemmas. Full reasoning is recorded in
[`investigations/2026-07-10-discretization-and-collar-tests.md`](../investigations/2026-07-10-discretization-and-collar-tests.md).
