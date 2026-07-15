---
id: "A4-closed-disk-exhaustion"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A4-restricted-witness-null"]
source: "A4-polar-area-nullness; closed-ball exhaustion of ℂ"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the countable closed-disk cover and intersection decomposition for the global set"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A4-restricted-witness-null.md|A4-restricted-witness-null]]

<!-- atom-query:graph-dependencies:end -->
















































# A4 child: closed disks exhaust the plane

## Statement

For any `S ⊆ ℂ`, with `D n = closedBall 0 (n + 1)`,
`S = ⋃ n : ℕ, (S ∩ D n)`.

## Recovered proof

The inclusion from right to left is immediate. For `z ∈ S`, choose a natural
number larger than `‖z‖`; then `z ∈ closedBall 0 (n + 1)`. This is the exact
countable exhaustion needed after the one-disk nullity child. The radius is
chosen as `n + 1` to avoid a zero-radius first disk without changing the
cover.

## Smaller children

- Archimedean existence of `n : ℕ` with `‖z‖ ≤ n + 1`;
- membership in `closedBall` from the norm inequality;
- extensionality for the union of intersections.

## Source correspondence

This is the exhaustion step in `dependency-proofs/PT3/proof-draft.md`, Lemma 2.
The exact `closedBall` radius convention is chosen locally and is equivalent
to the source's increasing disk exhaustion.

## Status

`source-needed-for-decomposition`: the set-extensionality and Archimedean
details are not yet packaged as a checked Lean atom.
