---
id: "A5-finite-polar-union"
package: "PT3"
kind: "source"
status: "assembly"
depends_on: ["A5-binary-polar-union", "A5-finite-family-induction"]
source: "dependency-proofs/PT3/proof-draft.md, Lemma 3; dependency-proofs/PT3/adapter-contract.md"
history: [{"status": "assembly", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "assembly", "date": "2026-07-15", "observation": "replaced the empty graph boundary with explicit binary and finite-induction children"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A5-binary-polar-union.md|A5-binary-polar-union]]
- [[dependency-proofs/PT3/atoms/A5-finite-family-induction.md|A5-finite-family-induction]]

<!-- atom-query:graph-dependencies:end -->















































# A5 atom: finite unions of polar sets

## Status

`assembly`

The recursive decomposition is recorded in the
[depth-first proof tree](A5-finite-polar-union-proof-tree.md).
The binary construction is isolated in [A5-binary-polar-union](A5-binary-polar-union.md),
and the finite-set induction in [A5-finite-family-induction](A5-finite-family-induction.md).

This is a local consequence of A3, not a second external interface.

## Human proof atom

Choose nontrivial subharmonic witnesses for `S` and `T`. By A3 local
finite-a.e. integrability, there is a point where both witnesses are finite.
A3 addition makes their sum a nontrivial subharmonic witness. At a point of
`S`, the first summand is `-∞` and the second is not `+∞`, so the sum is
`-∞`; similarly for `T`. Hence `S ∪ T` is polar. Induction gives finite
unions; no countable-union polarity is claimed.

## Source correspondence

The binary argument is Lemma 3 of `dependency-proofs/PT3/proof-draft.md`;
the finite-family interface and its induction convention are recorded in
`dependency-proofs/PT3/adapter-contract.md`. The A5 result remains
conditional on the unresolved A3 local-integrability and addition source
theorems.

## Dependencies

- A3 local finite-a.e. integrability;
- A3 subharmonic addition;
- `EReal` endpoint arithmetic.

## Acceptance test

Derive the finite-family theorem from the binary theorem and remove the legacy
duplicate PT2 field once the shared PT3 package is complete.
