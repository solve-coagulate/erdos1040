---
id: "potential-positivity-implies-mu-zero"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Positive Potential Implies Zero Lemniscate Area

## Status

proven

## Evidence type

`conditional-human-assembly`: the endgame bookkeeping is written, but the
interior measure limit, equilibrium q.e. step, exterior buffer, root-counting,
area-transfer, root-bound, and polynomial-level leaves must be closed
independently. The depth-first proof tree is
[`positive-potential-zero-proof-tree.md`](../dependency-proofs/local-analytic/positive-potential-zero-proof-tree.md).

## Statement

Let `K` be compact with `cap(K)=1` and `H` its filled polynomial hull. Assume that, for every `epsilon > 0`, there is a finite positive measure `nu` supported on `K` such that

`area({z in H : U^nu(z) <= 0}) < epsilon`.

Then `mu(K)=0`.

## Source

- Source: review note PDF (see `index/source-bibliography.md`)

## Dependencies

- exterior buffer
- root-counting approximation
- area transfer
- normalization issue
- polynomial lemniscate boundary has zero area

## Notes

Fix `epsilon>0` and choose `nu` from the hypothesis. Because the sets
`{U^nu<=1/m}` decrease almost everywhere to `{U^nu<=0}` as `m` tends to
infinity, choose `m` so that `mU^nu` is at most `1` on only slightly more than
the prescribed exceptional area in `H`. Add `B omega`, where `B` is supplied
by the exterior-buffer proof with a positive margin greater than `1` outside
an exterior exceptional set of arbitrarily small area. Since `U^omega=0`
quasi-everywhere on `H`, the resulting positive measure
`tau=mnu+Bomega` has

`area({z in D(0,R):U^tau(z)<=1})`

arbitrarily small for a sufficiently large disk `D(0,R)`.

Apply root-counting approximation to `tau`. The normalized polynomial
potentials converge to `U^tau` in `L^1(D(0,R))`, and the area-transfer lemma
at threshold `1` gives an arbitrarily small unit sublevel set inside the disk.
Choose `R` larger than the root bound plus one; outside it every such monic
root polynomial has modulus greater than one. This proves `mu(K)=0`.

The area-transfer step controls `{|P_n|<=1}`.  Since a nonconstant
polynomial's level set `{|P_n|=1}` has area zero, this equals the area of the
strict lemniscate used in the definition of `mu(K)`; see
[`atoms/polynomial-level-boundary-zero-area.md`](polynomial-level-boundary-zero-area.md).

The argument is formalization-ready only after the linked proof trees and
their source/API leaves are individually closed; the composite paragraph is
not itself evidence that those dependencies are proved.
