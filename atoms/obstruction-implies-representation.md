---
id: "obstruction-implies-representation"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Obstruction Implies Representation

## Status

proven

## Evidence type

`conditional-human-assembly`: the proof compresses q.e. boundary maximum
principles, equilibrium normalization, harmonic continuation, differentiation
under the integral, Laurent coefficient extraction, and polynomial extension.
Its depth-first proof tree is
[`obstruction-representation-proof-tree.md`](../dependency-proofs/local-analytic/obstruction-representation-proof-tree.md).

## Statement

Let `K` be compact with `cap(K)=1`, let `H=bK`, and let `omega` be the
equilibrium measure. If `lambda` is a probability measure supported on `H`
and

`U^lambda<=0` quasi-everywhere on `K`,

then `lambda` represents the equilibrium moment functional on `P(H)`:

`integral_H f d lambda=integral_K f d omega` for every `f in P(H)`.

## Source

- Source: long LaTeX note (see `index/source-bibliography.md`)

## Dependencies

- quasi-everywhere boundary maximum principle for bounded-above harmonic
  functions
- equilibrium potential equals the exterior Green function when `cap(K)=1`
- Laurent expansion of exterior logarithmic potentials

## Notes

Let `Omega=C\H` and set `h=U^lambda-U^omega` on `Omega`. The two measures
have equal mass, so `h` is harmonic on `Omega`, extends harmonically across
infinity with `h(infinity)=0`, and is bounded above. Outside a polar subset of
`partial Omega`, one has `U^lambda<=0` by hypothesis and
`U^omega=0`; at every such regular boundary point,
`limsup_(z->xi,z in Omega) h(z)<=0`. The quasi-everywhere boundary maximum
principle gives `h<=0` on `Omega`. Since infinity is an interior point of the
sphere-domain `Omega union {infinity}` and `h` attains its maximum `0` there,
the strong maximum principle gives `h=0` on `Omega`.

Differentiating the equality of exterior potentials gives equality of the
exterior Cauchy transforms. Their Laurent expansions at infinity give
`integral z^n d lambda=integral z^n d omega` for every `n>=0`, and uniform
approximation then yields the result for every member of `P(H)`.

This argument handles arbitrary probability measures; absolute continuity is
not needed. Full reasoning is recorded in
[`investigations/2026-07-10-discretization-and-collar-tests.md`](../investigations/2026-07-10-discretization-and-collar-tests.md).
