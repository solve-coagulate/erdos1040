---
id: "exterior-buffer"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Exterior Buffer

## Status

proven

## Evidence type

`conditional-human-assembly`: the parameter choice is elementary, but the
proof depends on A9 Green positivity/continuity, local logarithmic `L¹`
integrability, continuity from above, and a tail estimate. Its depth-first
proof tree is [`exterior-buffer-proof-tree.md`](../dependency-proofs/local-analytic/exterior-buffer-proof-tree.md).

## Statement

Let `K` be compact with `cap(K)=1`, let `H=bK`, let `omega` be its
equilibrium measure, and let `nu` be any finite positive measure on `K`.
For every `R>0`, `delta>0`, and `L>0`, there are `B>0` and an open set
`E_out subset D(0,R)\H` of area less than `delta` such that

`U^(B omega+nu)>L`

on `(D(0,R)\H)\E_out`.

## Source

- Source: long LaTeX note (see `index/source-bibliography.md`)

## Dependencies

- positivity of the exterior Green function
- continuity from above for finite planar measure
- local `L^1` integrability of logarithmic potentials

## Notes

Let `g=U^omega` on `Omega=C\H`. Then `g` is continuous and strictly positive
on `Omega`. For `alpha>0`, the open sets

`{z in D(0,R)\H : g(z)<2alpha}`

decrease to the empty set as `alpha` decreases to zero, so their areas tend to
zero. Also `U^nu` belongs to `L^1(D(0,R))`: this follows by Tonelli from the
local integrability of `log|z-a|`, uniformly for `a` in compact `K`. Hence
`area({U^nu<-T} cap (D(0,R)\H))` tends to zero as `T` tends to infinity.

Choose `alpha` so that the first set has area less than `delta/2`, then choose
`B` so large that both `{U^nu<-B alpha}` has area less than `delta/2` and
`B alpha>L`. Their union is an open exceptional set (logarithmic potentials
are upper semicontinuous). On its complement, `g>=2alpha` and
`U^nu>=-B alpha`, whence `B g+U^nu>=B alpha>L`. This proof does not use
regular boundary points.

Full reasoning is recorded in
[`investigations/2026-07-10-discretization-and-collar-tests.md`](../investigations/2026-07-10-discretization-and-collar-tests.md).
