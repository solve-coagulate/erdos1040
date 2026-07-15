---
id: "obstruction-deletion-implies-mu-zero"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Obstruction Deletion Implies Zero Lemniscate Area

## Status

proven

## Evidence type

`conditional-human-assembly`: this is an end-to-end route assembly depending
on the obstruction-representation, L¹ cone, exterior-buffer, root-counting,
area-transfer, normalization, and polynomial-boundary trees. Its depth-first
tree is [`obstruction-deletion-proof-tree.md`](../dependency-proofs/local-analytic/obstruction-deletion-proof-tree.md).

## Statement

Let `K subset C` be compact with `cap(K)=1`, let `H=bK`, and let `omega` be
the equilibrium measure. Assume that for every `epsilon>0` there is a compact
set `L subset H` such that

`area(H\L)<epsilon`

and no absolutely continuous probability measure supported on `L` represents
the equilibrium moment functional on `P(H)`. Then `mu(K)=0`.

## Source

- Independent assembly of the source note's obstruction route; see
  [`investigations/2026-07-10-discretization-and-collar-tests.md`](../investigations/2026-07-10-discretization-and-collar-tests.md).

## Dependencies

- [`atoms/obstruction-implies-representation.md`](obstruction-implies-representation.md)
- [`atoms/l1-cone-separation.md`](l1-cone-separation.md)
- [`atoms/exterior-buffer.md`](exterior-buffer.md)
- [`atoms/root-counting-approximation.md`](root-counting-approximation.md)
- [`atoms/area-transfer.md`](area-transfer.md)
- [`atoms/normalization-issue.md`](normalization-issue.md)

## Notes

By obstruction-to-representation, the hypothesis rules out every absolutely
continuous probability obstruction on `L`. The `L^1` cone bridge then supplies
a positive measure on `K` whose potential exceeds `1/2` outside a subset of
`L` of arbitrarily small area. Include `H\L` in the exceptional set, scale the
measure to obtain a fixed positive threshold, and add a large multiple of
`omega`. The exterior-buffer lemma gives the same threshold outside `H`, up to
arbitrarily small area. Root-counting approximation and area transfer then
produce a monic polynomial with roots in `K` and arbitrarily small unit
lemniscate area.

Thus the stated deletion property is a sufficient conditional route. It has
no additional conceptual step, but its dependent proof trees must be closed
before it is described as a formalization-ready theorem.
