---
id: "empty-interior-hull-theorem"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Empty-Interior Filled Hull Theorem

## Status

proven

## Evidence type

`conditional-human-assembly`: the result depends on Mergelyan, Riesz
representation uniqueness, support/disk measure facts, and the composite
obstruction-deletion theorem. Its depth-first proof tree is
[`empty-interior-hull-proof-tree.md`](../dependency-proofs/local-analytic/empty-interior-hull-proof-tree.md).

## Statement

Let `K subset C` be compact with `cap(K)=1`, and let `H=bK`. If
`interior(H)` is empty, then

`mu(K)=0`.

This includes filled hulls of positive planar area with empty Euclidean
interior.

## Source

- Independent consequence of Mergelyan approximation and
  [`atoms/obstruction-deletion-implies-mu-zero.md`](obstruction-deletion-implies-mu-zero.md).
- Full reasoning: [`investigations/2026-07-10-empty-interior-hull.md`](../investigations/2026-07-10-empty-interior-hull.md).

## Dependencies

- Mergelyan's theorem
- Riesz representation uniqueness for `C(H)`
- [`atoms/obstruction-deletion-implies-mu-zero.md`](obstruction-deletion-implies-mu-zero.md)

## Notes

Because `H` is a filled hull, `C\H` is connected. With `interior(H)=empty`,
Mergelyan's theorem gives `P(H)=C(H)`. Therefore the equilibrium moment
functional has exactly one representing probability measure, namely the
equilibrium measure `omega`.

Choose `x in supp(omega)`. Every disk about `x` has positive `omega` mass,
while disks can have arbitrarily small planar area. For any `epsilon>0`, take
a disk `B(x,r)` with `area(B(x,r))<epsilon` and put
`L=H\B(x,r)`. Then `area(H\L)<epsilon`, but `omega` is not supported on
`L`; uniqueness shows that no representing measure is supported on `L`.
The obstruction-deletion conditional theorem now gives `mu(K)=0`.
