---
id: "PT2-interface"
package: "PT2"
kind: "interface"
status: "assembly"
depends_on: ["A11-harmonic-measure", "A12-one-pole-balayage", "A13-shared-exceptional-witness"]
history: [{"status": "assembly", "date": "2026-07-15", "observation": "package interface added as the depth-one EHP dependency"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT2/atoms/A11-harmonic-measure.md|A11-harmonic-measure]]
- [[dependency-proofs/PT2/atoms/A12-one-pole-balayage.md|A12-one-pole-balayage]]
- [[dependency-proofs/PT2/atoms/A13-shared-exceptional-witness.md|A13-shared-exceptional-witness]]

<!-- atom-query:graph-dependencies:end -->


# PT2 interface proof

## Statement

Construct the PT2 exterior-balayage package required by the main EHP proof.

## Source correspondence

See [PT2 README](../../PT2/README.md) and its linked source proof draft.

## Scheduling

This interface is a depth-one child of `EHP-capacity-one`. Its package atoms
are expanded only after this node has been classified as decomposed.
