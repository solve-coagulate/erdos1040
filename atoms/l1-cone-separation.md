---
id: "l1-cone-separation"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# L1 Cone Separation

## Status

proven

## Evidence type

`conditional-human-assembly`: the composite argument is written, but its
Hahn–Banach, `L¹`/`L∞` duality, logarithmic-kernel integrability, and
normalization leaves still require independent checks. The depth-first proof
tree is
[`l1-cone-separation-proof-tree.md`](../dependency-proofs/local-analytic/l1-cone-separation-proof-tree.md).

## Statement

Let `L` be a compact planar set of finite area and put `X=L^1(L,dA)`.
For `a in K`, let `k_a(z)=log|z-a|`, let

`C={U^nu|_L : nu is a finite positive measure on K}`

and let `N={f in X:f<=0 almost everywhere}`. If there is no absolutely
continuous probability measure `lambda=g dA` supported on `L` with
`U^lambda(a)<=0` for quasi-every `a in K`, then

`1 in closure(C+N)` in `X`.

Consequently, for every `eta>0`, some finite positive measure `nu` on `K`
satisfies

`area({z in L:U^nu(z)<=1/2})<2eta`.

## Source

- Source: long LaTeX note (see `index/source-bibliography.md`)

## Dependencies

- Hahn-Banach separation of a closed convex cone in `L^1`
- `L^1` integrability of logarithmic kernels on bounded planar sets
- the root-counting investigation's continuity of `a -> k_a` in `L^1`

## Notes

Suppose that `1` is outside `closure(C+N)`. Real Hahn--Banach separation gives
`g in L^infinity(L)` with

`integral_L g dA>0` and `integral_L gq dA<=0` for every
`q in C+N`; the cone property removes the separation constant. Applying this
to every nonpositive function in `N` gives `g>=0` almost everywhere. Applying
it to each positive multiple of `k_a` gives

`integral_L g(z)log|z-a|dA(z)<=0` for every `a in K`.

The integral is finite for every `a`: `g` is bounded, `L` is bounded, and the
logarithmic singularity is planar-`L^1`. Thus
`lambda=g dA/integral_L g dA` is an absolutely continuous probability measure
whose potential is nonpositive everywhere on `K`, contradicting the
hypothesis. This proves the closure statement.

Choose `U^nu+n` within `eta` of `1` in `L^1`, with `n<=0`. On
`{U^nu<=1/2}`, the absolute error is at least `1/2`; Chebyshev gives the
displayed area bound. Full reasoning is recorded in
[`investigations/2026-07-10-discretization-and-collar-tests.md`](../investigations/2026-07-10-discretization-and-collar-tests.md).
