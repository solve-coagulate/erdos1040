---
id: "A3-addition-usc-finite-thresholds"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-addition-singular-locus", "A3-local-positive-point-bound", "A3-addition-finite-real-representatives"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3FiniteERealThresholds.lean"
source: "Ransford §§2.5–2.6; EReal upper-semicontinuity neighborhood formulation"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the two finite thresholds and their addition for USC at a finite sum"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated finite EReal representative extraction before strict-margin selection"}, {"status": "proven", "date": "2026-07-15", "observation": "proved finite EReal threshold selection and strict sum bound; canonical narrow Lean check passed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-singular-locus.md|A3-addition-singular-locus]]
- [[dependency-proofs/PT3/atoms/A3-local-positive-point-bound.md|A3-local-positive-point-bound]]
- [[dependency-proofs/PT3/atoms/A3-addition-finite-real-representatives.md|A3-addition-finite-real-representatives]]

<!-- atom-query:graph-dependencies:end -->




































# A3 child: finite-branch USC threshold selection

## Statement

If `u z` and `v z` are finite EReal values, `b` is a finite real upper
threshold, and `u z + v z < b`, there are finite real `r` and `s` such that

```text
u z < r,  v z < s,  and  r + s < b.
```

Consequently, neighborhoods witnessing `u < r` and `v < s` yield a
neighborhood on which `u + v < b`.

## Recovered proof

Take small positive real margins above the real representatives of `u z` and
`v z`, and use the strict real inequality for their sum below `b` whenever
the desired USC conclusion has been reduced to that finite branch. The
intersection of the two neighborhood witnesses is again a neighborhood of
`z`; finite EReal addition preserves the strict bound. The no-`+∞` hypothesis
ensures that the pointwise addition does not enter an undefined endpoint
case.

## Smaller children

- finite EReal values admit real representatives;
- [finite-real representative child](A3-addition-finite-real-representatives.md);
- strict real addition and margin selection;
- intersection of two neighborhood filters;
- finite EReal coercion/addition order lemmas.

## Status and verification

`proven`: the numerical finite-branch threshold selection is implemented in
the standalone Lean atom below. The neighborhood-filter intersection remains
part of the higher USC source step.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3FiniteERealThresholds.lean`

## Source correspondence

This is the finite-valued branch of the USC addition proof recorded in the
Ransford §§2.5–2.6 source argument.
