---
id: "A3-addition-ae-complement-null"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-addition-endpoint-union-null"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3AdditionAEComplementNull.lean"
source: "Mathlib ae_iff; A3-addition-ae-finite-sum-replacement"
history: [{"status": "proven", "date": "2026-07-15", "observation": "isolated the complement-of-a-null-set ae filter step; canonical narrow check passed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-endpoint-union-null.md|A3-addition-endpoint-union-null]]

<!-- atom-query:graph-dependencies:end -->





















# A3 child: almost-everywhere complement of a null set

## Statement

If `μ s = 0`, then `∀ᵐ x ∂μ, x ∉ s`.

## Role

This is the first precise child of the finite-a.e. finite-sum replacement:
the four endpoint loci have null union, so all finite-value pointwise
arithmetic may be transferred to the complement almost everywhere.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3AdditionAEComplementNull.lean`
