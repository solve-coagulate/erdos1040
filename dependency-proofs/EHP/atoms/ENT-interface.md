---
id: "ENT-interface"
package: "ENT"
kind: "interface"
status: "assembly"
depends_on: ["A1-separator-entire-function", "A2-asymptotic-real-growth"]
history: [{"status": "assembly", "date": "2026-07-15", "observation": "package interface added as the depth-one EHP dependency"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-separator-entire-function.md|A1-separator-entire-function]]
- [[dependency-proofs/ENT/atoms/A2-asymptotic-real-growth.md|A2-asymptotic-real-growth]]

<!-- atom-query:graph-dependencies:end -->


# ENT interface proof

## Statement

Construct the entire-separator package required by the main EHP proof.

## Source correspondence

See [ENT README](../../ENT/README.md) and its linked source proof draft.

## Scheduling

This interface is a depth-one child of `EHP-capacity-one`. Its package atoms
are expanded only after this node has been classified as decomposed.
