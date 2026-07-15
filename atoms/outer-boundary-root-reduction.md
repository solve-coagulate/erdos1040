---
id: "outer-boundary-root-reduction"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Outer-Boundary Root Reduction

## Status

proven

## Evidence type

`conditional-human-assembly`: the proof uses filled-hull topology,
maximum-modulus on components, capacity invariance, and infimum monotonicity.
Its depth-first proof tree is
[`outer-boundary-root-reduction-proof-tree.md`](../dependency-proofs/local-analytic/outer-boundary-root-reduction-proof-tree.md).

## Statement

Let `K subset C` be compact and let `H=bK` be its filled polynomial hull. Put
`B=partial H`. Then

`B subset K`, `bB=H`, and `cap(B)=cap(K)`.

Moreover,

`mu(K)<=mu(B)`.

Consequently, the capacity-one target reduces to proving `mu(B)=0` for outer
boundaries `B=partial H` of filled compact sets `H` with `cap(H)=1`.

## Source

- Elementary hull and maximum-modulus reduction, used implicitly by the
  boundary-root literature constructions. Full reasoning in
  [`investigations/2026-07-10-outer-boundary-reduction.md`](../investigations/2026-07-10-outer-boundary-reduction.md).

## Dependencies

- maximum-modulus principle on the interior components of a filled compact
- monotonicity of the root-constrained infimum

## Notes

If `x in partial H` were not in the compact set `K`, a small disk around `x`
would avoid `K` and meet the unbounded component of `C\K`; hence `x` would not
belong to the filled hull, a contradiction. Thus `B subset K`.

Because `H` is filled, it is polynomially convex. Every polynomial attains
its maximum on `H` at `partial H` (apply the maximum-modulus principle to
each interior component), so `H subset bB`. The reverse inclusion follows
from `B subset H` and polynomial convexity of `H`. Thus `bB=H`, giving the
capacity equality. Every polynomial whose roots lie in `B` is also admissible
for `K`, which gives `mu(K)<=mu(B)`.

Although `B` has empty Euclidean interior, its filled hull can have nonempty
interior. Therefore this reduction does not invoke the empty-filled-hull
theorem.
