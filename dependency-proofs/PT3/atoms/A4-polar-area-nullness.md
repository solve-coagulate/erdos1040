---
id: "A4-polar-area-nullness"
package: "PT3"
kind: "source"
status: "assembly"
depends_on: ["A4-singular-level-null-from-integrability", "A4-restricted-witness-null", "A4-closed-disk-exhaustion", "A4-countable-null-union"]
source: "dependency-proofs/PT3/proof-draft.md; A4-polar-area-nullness-proof-tree.md"
history: [{"status": "assembly", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "assembly", "date": "2026-07-15", "observation": "decomposed the measure bridge into singular-level nullity, restricted witness nullity, disk exhaustion, and countable-null-union children"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A4-singular-level-null-from-integrability.md|A4-singular-level-null-from-integrability]]
- [[dependency-proofs/PT3/atoms/A4-restricted-witness-null.md|A4-restricted-witness-null]]
- [[dependency-proofs/PT3/atoms/A4-closed-disk-exhaustion.md|A4-closed-disk-exhaustion]]
- [[dependency-proofs/PT3/atoms/A4-countable-null-union.md|A4-countable-null-union]]

<!-- atom-query:graph-dependencies:end -->
















































# A4 atom: polar sets have zero planar area

## Status

`assembly`

The recursive decomposition is recorded in the
[depth-first proof tree](A4-polar-area-nullness-proof-tree.md).

This is a local human proof, conditional only on A3 local finite-a.e. and the
four explicit A4 measure children recorded in the proof tree.

## Human proof atom

Let `S` be contained in the `-∞` locus of a nontrivial subharmonic witness
`u`. On each compact closed disk, A3 gives `u ≠ -∞` almost everywhere, so the
intersection of `S` with that disk has zero area. The closed disks of radius
`n+1` cover `ℂ`; countable-union nullness gives area `S = 0`.

## Dependencies

- A3 local extended-real integrability;
- restriction-measure monotonicity;
- compact closed-disk exhaustion and countable-union nullness.

## Source correspondence

The classical argument is Lemma 2 of `dependency-proofs/PT3/proof-draft.md`.
Its local-integrability premise is the A3 source theorem; the measure bridge
is decomposed into the four A4 children linked above.

## Acceptance test

The local disk-exhaustion proof may be formalized once A3 is available. It
must not be promoted to an unconditional PT3 theorem while A3 is a source
contract.
