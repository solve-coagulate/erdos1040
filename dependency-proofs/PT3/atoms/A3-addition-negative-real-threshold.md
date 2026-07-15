---
id: "A3-addition-negative-real-threshold"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3NegativeRealThreshold.lean"
source: "Ransford §§2.5–2.6; bottom-valued USC addition threshold split"
history: [{"status": "proven", "date": "2026-07-15", "observation": "proved existence of a real r with r+s<b and passed the canonical narrow Lean check"}]
---
# A3 child: sufficiently negative real threshold

## Statement

For real `s` and `b`, there is a real `r` such that `r + s < b`.

## Proof

Take `r = b - s - 1`; then `r+s = b-1 < b`.

## Role in PT3

This is the numerical subchild used after extracting a finite upper threshold
for the non-bottom summand in the bottom-valued upper-semicontinuity branch.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3NegativeRealThreshold.lean`
