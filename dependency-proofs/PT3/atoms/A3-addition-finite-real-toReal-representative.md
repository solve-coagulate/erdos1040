---
id: "A3-addition-finite-real-toReal-representative"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-addition-singular-locus"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3FiniteRealRepresentative.lean"
source: "Mathlib EReal finite-value coercion/toReal API; Ransford §§2.5–2.6 USC addition"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the finite-value coercion/toReal inverse needed by the USC addition branch"}, {"status": "proven", "date": "2026-07-15", "observation": "proved the finite EReal coercion inverse and order representative equivalence; narrow check passed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-singular-locus.md|A3-addition-singular-locus]]

<!-- atom-query:graph-dependencies:end -->


































# A3 source child: recover the real representative

## Statement

For `x : EReal` with `x ≠ ⊥` and `x ≠ ⊤`, set `r := x.toReal`. Then
`(r : EReal) = x`. Consequently, for finite `x y`, the order comparison
`x < y` is equivalent to `x.toReal < y.toReal`.

## Exact proof obligation

Apply the pinned finite-branch theorem for `EReal.toReal` and its coercion
inverse. The order conclusion is a separate rewrite through those identities;
it must not be obtained by simplifying endpoint cases, since endpoint values
are precisely excluded by the hypotheses.

## Smaller children

- identify the exact theorem proving `(x.toReal : EReal) = x` under both
  endpoint exclusions;
- identify the exact finite coercion order-reflection theorem;
- package the two rewrites in the representative interface used by the USC
  threshold split.

## Status

`proven`: the finite coercion inverse and its order-representative consequence
are checked in a standalone Lean atom. The surrounding USC threshold split
remains source-facing.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3FiniteRealRepresentative.lean`
