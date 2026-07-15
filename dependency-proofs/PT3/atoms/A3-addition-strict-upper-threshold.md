---
id: "A3-addition-strict-upper-threshold"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-local-positive-point-bound"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3AdditionStrictUpperThreshold.lean"
source: "Mathlib EReal order API; Ransford §§2.5–2.6 USC addition threshold split"
history: [{"status": "proven", "date": "2026-07-15", "observation": "derived a finite real strict upper threshold from x ≠ +∞ using the EReal real-between theorem; canonical narrow Lean check passed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-local-positive-point-bound.md|A3-local-positive-point-bound]]

<!-- atom-query:graph-dependencies:end -->




























# A3 child: strict finite upper threshold below `+∞`

## Statement

For `x : EReal` with `x ≠ ⊤`, there is a real `m` such that
`x < (m : EReal)`.

## Proof

The endpoint exclusion gives `x < ⊤`. Apply `EReal.lt_iff_exists_real_btwn`
to obtain a real point strictly between `x` and `⊤`, retaining the lower
inequality.

## Role in PT3

This is the strict finite threshold needed for the finite-valued branch of the
USC addition argument.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3AdditionStrictUpperThreshold.lean`
