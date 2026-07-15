---
id: "A3-eReal-branch-composition-measurable"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-eReal-positive-branch-measurable", "A3-eReal-negative-branch-measurable"]
source: "Mathlib measurable composition API; ERealFiniteAE branch convention"
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3ERealBranchCompositionMeasurable.lean"
history: [{"status": "proven", "date": "2026-07-15", "observation": "packaged measurable positive and negative branches after composition with a measurable EReal-valued function; canonical narrow check passed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-positive-branch-measurable.md|A3-eReal-positive-branch-measurable]]
- [[dependency-proofs/PT3/atoms/A3-eReal-negative-branch-measurable.md|A3-eReal-negative-branch-measurable]]

<!-- atom-query:graph-dependencies:end -->





# A3 child: measurable branch compositions

## Statement

If `u : α → EReal` is measurable, then its nonnegative positive and negative
branch representatives

`x ↦ ENNReal.ofReal (max (u x).toReal 0)` and
`x ↦ ENNReal.ofReal (max (-(u x).toReal) 0)`

are measurable.

## Proof and verification

Compose the scalar branch maps with `u`. The standalone theorem was checked
with:

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealBranchCompositionMeasurable.lean`
