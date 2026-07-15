---
id: "PT3-interface"
package: "PT3"
kind: "interface"
status: "assembly"
depends_on: ["A3-local-eReal-integrability", "A3-subharmonic-addition", "A3-logarithmic-singleton-witness", "A4-polar-area-nullness", "A5-finite-polar-union"]
history: [{"status": "assembly", "date": "2026-07-15", "observation": "package interface added as the depth-one EHP dependency"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-local-eReal-integrability.md|A3-local-eReal-integrability]]
- [[dependency-proofs/PT3/atoms/A3-subharmonic-addition.md|A3-subharmonic-addition]]
- [[dependency-proofs/PT3/atoms/A3-logarithmic-singleton-witness.md|A3-logarithmic-singleton-witness]]
- [[dependency-proofs/PT3/atoms/A4-polar-area-nullness.md|A4-polar-area-nullness]]
- [[dependency-proofs/PT3/atoms/A5-finite-polar-union.md|A5-finite-polar-union]]

<!-- atom-query:graph-dependencies:end -->


# PT3 interface proof

## Statement

Construct the PT3 polar-set and planar-area package required by the main EHP
proof.

## Source correspondence

See [PT3 README](../../PT3/README.md) and its linked source proof draft.

## Scheduling

This interface is a depth-one child of `EHP-capacity-one`. Its package atoms
are expanded only after this node has been classified as decomposed.
