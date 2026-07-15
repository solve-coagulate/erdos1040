---
id: "A5-finite-family-induction"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A5-empty-polar-base", "A5-binary-polar-union"]
source: "dependency-proofs/PT3/adapter-contract.md; dependency-proofs/PT3/proof-draft.md, Lemma 3"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the binary induction step after separating the empty-family base"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A5-empty-polar-base.md|A5-empty-polar-base]]
- [[dependency-proofs/PT3/atoms/A5-binary-polar-union.md|A5-binary-polar-union]]

<!-- atom-query:graph-dependencies:end -->















































# A5 child: finite-family induction

## Statement

For a finite family `F : Finset (Set ℂ)`, if every member of `F` is polar,
then `⋃ S ∈ F, S` is polar.

## Recovered proof

Induct on `F`. The empty-family case is the separate
[A5-empty-polar-base](A5-empty-polar-base.md) child. For insertion of `S` into
a family, the induction hypothesis gives polarity of the old union and the
binary-union child gives polarity of `S ∪ oldUnion`. Remove duplicate members
using the standard finite-set union identity.

## Source correspondence

This is the finite-induction sentence following the binary case in Lemma 3 of
`dependency-proofs/PT3/proof-draft.md` and the displayed `finitePolarUnion`
interface in `dependency-proofs/PT3/adapter-contract.md`.

## Status

`source-needed-for-decomposition`: the combinatorial induction is explicit,
but the exact project theorem remains downstream of the unresolved A3 source
theorems.
