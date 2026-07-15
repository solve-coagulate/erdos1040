---
id: "A3-addition-usc-threshold-split"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-addition-singular-locus", "A3-local-positive-point-bound", "A3-addition-strict-upper-threshold", "A3-addition-strict-real-margin", "A3-addition-negative-real-threshold", "A3-addition-eReal-strict-coercion", "A3-addition-finite-eReal-thresholds", "A3-addition-usc-threshold-split-negative-margin"]
source: "Ransford §§2.5–2.6; EReal order and upper-semicontinuity threshold argument"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the finite real threshold split used to prove USC at a bottom-valued sum"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered and linked strict real margin selection, sufficiently negative threshold choice, finite EReal coercion order, and finite-value threshold packaging as standalone children"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split the sufficiently negative threshold choice into an explicit real-margin child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-singular-locus.md|A3-addition-singular-locus]]
- [[dependency-proofs/PT3/atoms/A3-local-positive-point-bound.md|A3-local-positive-point-bound]]
- [[dependency-proofs/PT3/atoms/A3-addition-strict-upper-threshold.md|A3-addition-strict-upper-threshold]]
- [[dependency-proofs/PT3/atoms/A3-addition-strict-real-margin.md|A3-addition-strict-real-margin]]
- [[dependency-proofs/PT3/atoms/A3-addition-negative-real-threshold.md|A3-addition-negative-real-threshold]]
- [[dependency-proofs/PT3/atoms/A3-addition-eReal-strict-coercion.md|A3-addition-eReal-strict-coercion]]
- [[dependency-proofs/PT3/atoms/A3-addition-finite-eReal-thresholds.md|A3-addition-finite-eReal-thresholds]]
- [[dependency-proofs/PT3/atoms/A3-addition-usc-threshold-split-negative-margin.md|A3-addition-usc-threshold-split-negative-margin]]

<!-- atom-query:graph-dependencies:end -->




































# A3 source child: split a finite upper threshold

## Statement

Given a finite real upper target `b`, choose finite real thresholds `r` and
`s` with `r + s < b`. If `u z = -∞` and `v z ≠ +∞`, the thresholds can be
chosen so that `u z < r` and `v z < s` in the extended-real order.

## Recovered proof

Choose a finite real upper bound `s` strictly above the finite value of `v z`
using `v z ≠ +∞`. Choose any finite `r` sufficiently negative that `r+s < b`;
then `u z = -∞ < r`. The strict real inequality lifts through the coercion
`ℝ → EReal`. This is the numerical step that permits the two USC
neighborhoods to be intersected.

## Smaller children

- `x ≠ +∞` gives a finite-real strict upper threshold for `x`;
- existence of a sufficiently negative real `r` with `r+s < b`;
- coercion/order lemmas for finite `EReal` values.

The numerical children are now explicit:

- `A3-addition-strict-real-margin` handles the finite branch `a+b<c`;
- `A3-addition-strict-upper-threshold` handles `x ≠ +∞` giving a strict
  finite-real upper threshold;
- `A3-addition-negative-real-threshold` handles the bottom branch;
- `A3-addition-eReal-strict-coercion` transfers strict real addition to `EReal`;
- `A3-addition-finite-eReal-thresholds` packages the finite-value case.

## Status and source obligation

`source-needed-for-decomposition`: the exact EReal threshold lemmas have not
yet been selected and checked in a standalone Lean atom.

## Source correspondence

This is the numerical substep suppressed in the bottom branch of the USC
addition proof in the Ransford §§2.5–2.6 source argument.
