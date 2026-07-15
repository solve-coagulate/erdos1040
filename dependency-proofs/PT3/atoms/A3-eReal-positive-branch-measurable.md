---
id: "A3-eReal-positive-branch-measurable"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-eReal-toReal-measurable"]
source: "Mathlib EReal.toReal and ENNReal.ofReal measurability API"
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3ERealPositiveBranchMeasurable.lean"
history: [{"status": "proven", "date": "2026-07-15", "observation": "proved measurability of the nonnegative EReal positive-part representative with the canonical narrow check"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-toReal-measurable.md|A3-eReal-toReal-measurable]]

<!-- atom-query:graph-dependencies:end -->





# A3 child: measurable positive EReal branch

## Statement

The map `x ↦ ENNReal.ofReal (max x.toReal 0)` is measurable from `EReal` to
`ℝ≥0∞`. It is the nonnegative branch used in the A3 extended-real
integrability packaging.

## Proof

Compose the global measurable `EReal.toReal` map with real `max` against zero,
then with `ENNReal.ofReal`.

## Status and Lean verification

`proven` after checking:

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealPositiveBranchMeasurable.lean`
