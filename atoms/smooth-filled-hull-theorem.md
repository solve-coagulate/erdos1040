---
id: "smooth-filled-hull-theorem"
package: "core"
kind: "research"
status: "needs-check"
depends_on: []
history: [{"status": "needs-check", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Smooth Filled-Hull Theorem

## Status

needs-check

## Evidence type

`source-required composite`: this is a corollary assembly of the cited smooth
theorem, not a local proof.

## Statement

Let `K subset C` be compact with `cap(K)=1`, and let `H=bK`. Suppose that

`H=closure(Omega)`

for a bounded open set `Omega` with `C^2`-smooth boundary. Then `mu(K)=0`.

## Source

- Corollary of the boundary-root construction in Krishnapur--Lundberg--
  Ramachandran, *On the area of polynomial lemniscates*, arXiv:2503.18270
  (2025), proof of Theorem 6. See
  [`atoms/smooth-capacity-one-theorem.md`](smooth-capacity-one-theorem.md).

## Dependencies

- [`atoms/smooth-capacity-one-theorem.md`](smooth-capacity-one-theorem.md)
- `partial(bK) subset K`

## Notes

The cited proof of Theorem 6 builds its signed and then positive measures on
`partial Omega` and discretizes them into roots on that boundary. Since
`partial H=partial Omega subset K`, those same monic polynomials are admissible
for the smaller root constraint `K`. Their lemniscate areas tend to zero.

This is stronger than merely applying the theorem to `H`: no monotonicity in
the wrong direction is being used. The actual constructed roots lie in `K`.
