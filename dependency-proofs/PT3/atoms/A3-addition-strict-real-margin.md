---
id: "A3-addition-strict-real-margin"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3StrictRealMargin.lean"
source: "Ransford §§2.5–2.6; finite-real threshold selection in USC addition"
history: [{"status": "proven", "date": "2026-07-15", "observation": "proved the strict real threshold-margin lemma and passed the canonical narrow Lean check"}]
---
# A3 child: strict real margin selection

## Statement

If `a + b < c` for real numbers, there are real `r` and `s` with
`a < r`, `b < s`, and `r + s < c`.

## Proof

Let `δ = c - a - b > 0` and choose `r = a + δ/3`, `s = b + δ/3`.
Then both thresholds are strict, while `r+s = a+b+2δ/3 < c`.

## Role in PT3

This is the numerical child needed by the finite-valued and bottom-valued
upper-semicontinuity branches for addition of extended-real functions.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3StrictRealMargin.lean`
