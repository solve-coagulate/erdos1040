---
id: "A3-addition-usc-intersection-threshold-add"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-addition-usc-finite-thresholds", "A3-addition-usc-neighborhood-intersection-basic"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3USCIntersectionThresholdAdd.lean"
source: "Elementary EReal order/addition; USC intersection assembly"
history: [{"status": "proven", "date": "2026-07-15", "observation": "isolated strict threshold addition on an intersected neighborhood; canonical narrow check passed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-usc-finite-thresholds.md|A3-addition-usc-finite-thresholds]]
- [[dependency-proofs/PT3/atoms/A3-addition-usc-neighborhood-intersection-basic.md|A3-addition-usc-neighborhood-intersection-basic]]

<!-- atom-query:graph-dependencies:end -->















# A3 Lean atom: strict EReal threshold addition on an intersection

## Statement

If `u < r` on `U` and `v < s` on `V`, then `u + v < r + s` on `U ∩ V`,
with real thresholds coerced into `EReal`.

## Proof

At a point of `U ∩ V`, project the membership into the two strict bounds,
apply strict monotonicity of EReal addition, and rewrite the sum of the
coerced real thresholds using `EReal.coe_add`.

## Verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3USCIntersectionThresholdAdd.lean`
