---
id: "A3-eReal-branch-sum-measurable"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-eReal-branch-composition-measurable"]
source: "Mathlib measurable addition API; ERealFiniteAE positive/negative branch convention"
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3ERealBranchSumMeasurable.lean"
history: [{"status": "proven", "date": "2026-07-15", "observation": "proved measurability of the positive-plus-negative branch integrand with the canonical narrow check"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-branch-composition-measurable.md|A3-eReal-branch-composition-measurable]]

<!-- atom-query:graph-dependencies:end -->





# A3 child: measurable sum of EReal branches

## Statement

For measurable `u : α → EReal`, the sum of its nonnegative positive and
negative branch representatives is measurable.

## Proof and verification

Use measurable addition on the two branch compositions. Checked with:

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealBranchSumMeasurable.lean`
