---
id: "A4-countable-null-union"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A4-closed-disk-exhaustion"]
source: "A4-polar-area-nullness; countable union of null measurable sets"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the final countable-union measure step from the disk exhaustion"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A4-closed-disk-exhaustion.md|A4-closed-disk-exhaustion]]

<!-- atom-query:graph-dependencies:end -->
















































# A4 child: countable disk pieces give global area nullity

## Statement

If `volume (S ∩ closedBall 0 (n + 1)) = 0` for every `n : ℕ`, then
`volume S = 0`.

## Recovered proof

Rewrite `S` using the closed-disk exhaustion. Apply the countable-union-null
theorem for Lebesgue measure to the sequence of measurable null pieces. This
is the only global measure step in A4; it does not require polarity to be
closed under countable unions.

## Smaller children

- measurability of the disk intersections when `S` is measurable;
- the exact countable-union null theorem in the Mathlib measure API.

## Source correspondence

This is the final measure step in `dependency-proofs/PT3/proof-draft.md`,
Lemma 2, after rewriting the plane as the countable union of disk pieces.

## Status

`source-needed-for-decomposition`: the final theorem-shaped measure API has
not yet been checked in a standalone Lean file.
