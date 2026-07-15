---
id: "boundary-balayage-approximation"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Boundary Balayage Approximation

## Status

proven

## Evidence type

`conditional-human-assembly`: the result depends on boundary single-layer
uniqueness, `C(B)` annihilator duality, one-pole balayage, and a q.e. maximum
principle. Its depth-first proof tree is
[`boundary-balayage-approximation-proof-tree.md`](../dependency-proofs/local-analytic/boundary-balayage-approximation-proof-tree.md).

## Statement

Let `H=closure(Omega)` be filled, let `B=partial H`, and let `omega` be the
capacity-one equilibrium measure. Assume the **boundary single-layer
uniqueness property**:

`U^sigma=0 on Omega for a finite real signed measure sigma on B`

implies `sigma=c omega` for some real `c`.

If `u` is continuous on `H`, harmonic on every component of `Omega`, and

`integral_B u d omega=0`.

Then, for every `delta>0`, there is a finite signed measure `theta` supported
on `B` such that

`sup_(z in Omega)|U^theta(z)-u(z)|<delta`.

## Source

- Conditional boundary-duality and interior-balayage replacement for the
  smooth paper's Lemma 12. Full proof and the remaining uniqueness question in
  [`investigations/2026-07-10-zero-area-boundary-extension.md`](../investigations/2026-07-10-zero-area-boundary-extension.md).

## Dependencies

- logarithmic balayage of an interior point mass onto a domain boundary
- quasi-everywhere maximum principle
- Riesz representation theorem and Hahn--Banach duality for `C(B)`
- equilibrium potential equals zero quasi-everywhere on `H`

## Notes

For `a in Omega`, put `f_a(x)=log|x-a|` on `B`. Under the stated uniqueness
property, the uniform closure of the real span of the `f_a` is exactly

`{f in C(B):integral f d omega=0}`.

Indeed, if a signed measure `sigma` on `B` annihilates every `f_a`, then
`U^sigma=0` on `Omega`, so the stated property gives `sigma=c omega`.
Hahn--Banach gives the displayed closure statement.

Approximate `u|B` uniformly by `sum_j c_j f_(a_j)`. For each `a_j`, sweep
`delta_(a_j)` from its interior component onto the boundary, obtaining
`beta_(a_j)`. The potential `U^(beta_(a_j))` is harmonic in the component and
has boundary values `f_(a_j)` quasi-everywhere; in every other component it
agrees with `log|z-a_j|`. Hence the signed sum
`theta=sum_j c_j beta_(a_j)` has the required uniform interior approximation
by the quasi-everywhere maximum principle.

The uniqueness assumption is automatic in the published smooth setting by
the continuity/maximal-principle argument in Lemma 12. It is not yet verified
for arbitrary rough boundaries.
