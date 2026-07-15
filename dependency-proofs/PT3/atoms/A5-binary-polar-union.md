---
id: "A5-binary-polar-union"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-local-eReal-integrability", "A3-subharmonic-addition", "A3-addition-singular-locus", "A3-addition-common-finite-point"]
source: "dependency-proofs/PT3/proof-draft.md, Lemma 3; Ransford §§2.5–2.6"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the binary finite-polar-union construction as the first A5 child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-local-eReal-integrability.md|A3-local-eReal-integrability]]
- [[dependency-proofs/PT3/atoms/A3-subharmonic-addition.md|A3-subharmonic-addition]]
- [[dependency-proofs/PT3/atoms/A3-addition-singular-locus.md|A3-addition-singular-locus]]
- [[dependency-proofs/PT3/atoms/A3-addition-common-finite-point.md|A3-addition-common-finite-point]]

<!-- atom-query:graph-dependencies:end -->















































# A5 child: binary union of polar sets

## Statement

For the shared predicate

```text
isPolar S := ∃ u, SubharmonicOn u univ ∧ (∃ z, u z ≠ -∞) ∧
  S ⊆ {z | u z = -∞},
```

if `isPolar S` and `isPolar T`, then `isPolar (S ∪ T)`.

## Recovered proof

Choose nontrivial witnesses `u` and `v`. On a fixed closed disk of positive
area, local extended-real integrability makes each witness finite almost
everywhere. The common-finite-point child supplies `z₀` where both values are
finite. Apply the subharmonic addition theorem to obtain the witness
`w z = u z + v z`; the common finite point proves that `w` is nontrivial.

If `z ∈ S`, then `u z = -∞` and the no-`+∞` condition on `v` gives
`w z = -∞`. The symmetric argument handles `z ∈ T`, using the endpoint
arithmetic child. Therefore `S ∪ T` is contained in the `-∞` locus of `w`.

## Source correspondence

This is the binary case of Lemma 3 in `dependency-proofs/PT3/proof-draft.md`,
with the common finite point made explicit by the A3 local-integrability
argument. It is a source decomposition, not a Lean theorem: the planar
subharmonic addition and local-integrability results are not yet available as
compiled project theorems.

## Status

`source-needed-for-decomposition`: the construction is fully specified, but
its two classical A3 inputs remain unresolved.
