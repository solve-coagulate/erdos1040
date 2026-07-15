---
id: "A3-eReal-negative-branch-measurable"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-eReal-toReal-measurable"]
source: "Mathlib EReal.toReal and ENNReal.ofReal measurability API"
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3ERealNegativeBranchMeasurable.lean"
history: [{"status": "proven", "date": "2026-07-15", "observation": "proved measurability of the nonnegative negative-part representative with the canonical narrow check"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-toReal-measurable.md|A3-eReal-toReal-measurable]]

<!-- atom-query:graph-dependencies:end -->





# A3 child: measurable negative EReal branch

## Statement

The map `x ↦ ENNReal.ofReal (max (-x.toReal) 0)` is measurable from `EReal` to
`ℝ≥0∞`. It is the nonnegative negative-part branch used in the A3
extended-real integrability packaging.

## Proof

Compose measurable `EReal.toReal` with negation and real `max` against zero,
then with `ENNReal.ofReal`.

## Status and Lean verification

`proven` after checking:

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealNegativeBranchMeasurable.lean`
