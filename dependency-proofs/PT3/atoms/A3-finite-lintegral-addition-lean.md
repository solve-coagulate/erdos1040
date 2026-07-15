---
id: "A3-finite-lintegral-addition-lean"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-eReal-positive-branch-measurable", "A3-eReal-negative-branch-measurable"]
source: "Mathlib MeasureTheory lintegral_add_left and ENNReal finite addition"
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3FiniteLIntegralAddition.lean"
history: [{"status": "proven", "date": "2026-07-15", "observation": "proved finite lower-integral addition for measurable nonnegative branches with the canonical narrow check"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-positive-branch-measurable.md|A3-eReal-positive-branch-measurable]]
- [[dependency-proofs/PT3/atoms/A3-eReal-negative-branch-measurable.md|A3-eReal-negative-branch-measurable]]

<!-- atom-query:graph-dependencies:end -->





# A3 Lean child: finite lower integral of a sum

## Statement

For almost-everywhere measurable nonnegative functions `p` and `q`, finiteness
of both lower integrals implies finiteness of the lower integral of `p + q`.

## Proof and verification

Rewrite with Mathlib’s `lintegral_add_left`, then apply finite addition in
`ℝ≥0∞`. Checked with:

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3FiniteLIntegralAddition.lean`
