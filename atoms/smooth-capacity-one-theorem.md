---
id: "smooth-capacity-one-theorem"
package: "core"
kind: "research"
status: "needs-check"
depends_on: []
history: [{"status": "needs-check", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Smooth Capacity-One Theorem

## Status

needs-check

## Evidence type

`source-required`: the cited smooth-boundary theorem has not been imported or
independently formalized here.

## Statement

Let `Omega` be a bounded open subset of `C` with `C^2`-smooth boundary, let
`K = closure(Omega)`, and assume `cap(K)=1`.  Then

`mu(K)=inf_n kappa_n(K,1)=0`.

Equivalently, there is a sequence of monic polynomials, all of whose zeros
belong to `K`, whose unit lemniscate areas tend to zero.

## Source

- M. Krishnapur, E. Lundberg, and K. Ramachandran, *On the area of polynomial
  lemniscates*, arXiv:2503.18270 (2025), Theorem 6 and Lemma 12; recorded in
  [`index/bibliography.md`](../index/bibliography.md).

## Dependencies

- Frostman's theorem for the equilibrium measure
- regularity and strict positive lower/upper density bounds for the equilibrium
  measure on a `C^2` boundary
- the boundary-potential approximation lemma (Lemma 12 in the cited paper)
- equal-weight boundary discretization and exterior potential control

## Notes

The cited proof first constructs a harmonic function on `Omega`, with zero
equilibrium-measure average, whose low sublevel set has arbitrarily small area.
Lemma 12 approximates it on compact subsets by potentials of signed boundary
measures.  Adding a sufficiently large multiple of the equilibrium measure
makes the measure positive without changing its potential on `Omega`; it is
then discretized into an equal-weight root measure.  Weak convergence to the
equilibrium measure supplies positivity outside a fixed collar, and the area of
the collar tends to zero.

This is a genuine partial result, not a proof for arbitrary compact `K`.
The proof uses boundary facts that are absent in the present general setting:
a positive bounded density relative to arclength, a boundary potential
approximation theorem, and quantitative control of boundary collars.  The
cited source is a preprint, and this theorem has not been independently
formalized in this repository.

## Investigation

- [`investigations/2026-07-10-smooth-domain-literature-audit.md`](../investigations/2026-07-10-smooth-domain-literature-audit.md)
