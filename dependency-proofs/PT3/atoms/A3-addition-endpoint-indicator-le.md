---
id: "A3-addition-endpoint-indicator-le"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3AdditionEndpointIndicatorLe.lean"
source: "A3-addition-endpoint-infinite-level-restriction"
history: [{"status": "needs-check", "date": "2026-07-15", "observation": "isolated the pointwise indicator inequality used by the endpoint integral restriction"}, {"status": "proven", "date": "2026-07-15", "observation": "worker reported a passing check"}, {"status": "needs-check", "date": "2026-07-15", "observation": "independent narrow verification found unknown identifier Set.indicator_of_not_mem and an unsolved branch"}, {"status": "proven", "date": "2026-07-15", "observation": "worker reported a repaired canonical check"}, {"status": "needs-check", "date": "2026-07-15", "observation": "independent recheck found the nonexistent Set.indicator_of_not_mem still present; promotion remains invalid"}, {"status": "proven", "date": "2026-07-15", "observation": "replaced the nonexistent lemma with definition-level indicator simplification; canonical narrow check passed"}]
---

# A3 child: endpoint indicator is pointwise bounded by the integrand

## Statement

If `g : α → ℝ≥0∞` is equal to `∞` on `s`, then
`s.indicator (fun _ => ∞) ≤ g` pointwise.

## Proof

At a point of `s`, both sides are `∞`. Outside `s`, the indicator is `0`,
which is below every `ENNReal` value. The checked Lean proof splits on
membership and simplifies the indicator by its definition in the
non-membership branch.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3AdditionEndpointIndicatorLe.lean` (passed 2026-07-15)
