---
id: "A3-addition-finite-eReal-thresholds"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-addition-finite-real-toReal-representative", "A3-addition-strict-real-margin", "A3-addition-eReal-strict-coercion"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3FiniteERealThresholds.lean"
source: "Ransford §§2.5–2.6; finite-valued USC addition threshold selection"
history: [{"status": "needs-check", "date": "2026-07-15", "observation": "added the finite-EReal threshold packaging; initial import-only check found unavailable child object files"}, {"status": "proven", "date": "2026-07-15", "observation": "made the standalone theorem self-contained and passed the canonical narrow Lean check"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-finite-real-toReal-representative.md|A3-addition-finite-real-toReal-representative]]
- [[dependency-proofs/PT3/atoms/A3-addition-strict-real-margin.md|A3-addition-strict-real-margin]]
- [[dependency-proofs/PT3/atoms/A3-addition-eReal-strict-coercion.md|A3-addition-eReal-strict-coercion]]

<!-- atom-query:graph-dependencies:end -->





























# A3 child: finite EReal threshold selection

## Statement

For finite EReal values `x`, `y`, and `b`, if
`x.toReal + y.toReal < b.toReal`, there are real `r,s` with
`x<r`, `y<s`, and `r+s<b` after EReal coercion.

## Proof

Choose real thresholds by the strict-margin lemma, then rewrite each finite
EReal value as the coercion of its `toReal` representative and transfer the
strict inequalities through coercion.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3FiniteERealThresholds.lean`
