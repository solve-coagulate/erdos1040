---
id: "finite-energy-boundary-single-layer-uniqueness"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Finite-Energy Boundary Single-Layer Uniqueness

## Status

proven

## Evidence type

`conditional-human-assembly`: the argument depends on finite-energy
definitions, quasi-continuity, fine non-thinness, a q.e. maximum principle,
and strict energy positivity. Its depth-first proof tree is
[`finite-energy-uniqueness-proof-tree.md`](../dependency-proofs/local-analytic/finite-energy-uniqueness-proof-tree.md).

## Statement

Let `H=closure(Omega)` be filled with `cap(H)=1`, let `B=partial H`, and let
`omega` be the equilibrium measure. Let `sigma` be a finite real signed
measure supported on `B` whose positive and negative parts have finite
logarithmic energy. Assume additionally that `Omega` is non-thin at
quasi-every point of `B`. If

`U^sigma=0 on Omega`,

then `sigma=sigma(B) omega`.

## Source

- Standard finite-energy potential argument; detailed in
  [`investigations/2026-07-10-finite-energy-single-layer.md`](../investigations/2026-07-10-finite-energy-single-layer.md).

## Dependencies

- quasi-continuity of finite-energy logarithmic potentials
- quasi-everywhere maximum principle
- strict positive definiteness of logarithmic energy for zero-mass signed
  measures of finite energy

## Notes

Set `m=sigma(B)` and `tau=sigma-m omega`. The measure `tau` has finite energy
and total mass zero. Its potential vanishes on `Omega`, and quasi-continuity
extends the zero boundary value to `B` outside a polar set because `Omega` is
non-thin there. On the exterior, `U^tau` is harmonic, has quasi-everywhere
boundary value zero, and tends to zero at infinity. The q.e. maximum principle
gives `U^tau=0` there as well.

Thus `U^tau=0` quasi-everywhere in the plane. Its finite logarithmic energy is
zero, and strict positive definiteness gives `tau=0`.

This does not settle the unrestricted uniqueness question: without the
non-thinness hypothesis, even a finite-energy charge is not yet controlled at
inward-thin boundary points.
