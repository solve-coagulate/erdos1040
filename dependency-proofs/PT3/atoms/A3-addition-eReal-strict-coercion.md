---
id: "A3-addition-eReal-strict-coercion"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3ERealStrictCoercion.lean"
source: "Mathlib EReal coercion/addition/order API; Ransford §§2.5–2.6"
history: [{"status": "proven", "date": "2026-07-15", "observation": "proved strict real addition transfers to EReal coercions and passed the canonical narrow Lean check"}]
---
# A3 child: strict addition of finite EReal thresholds

## Statement

For real `r s b`, `r+s<b` implies `(r:EReal)+(s:EReal)<(b:EReal)`.

## Proof

Rewrite the EReal sum using `EReal.coe_add`, then apply the strict order
embedding of real coercion into `EReal`.

## Role in PT3

This is the order/arithmetic child used when two USC neighborhood bounds are
combined into a bound for the sum.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealStrictCoercion.lean`
