---
id: "A3-addition-usc-threshold-split-negative-margin"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-addition-strict-real-margin", "A3-addition-negative-real-threshold"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3AdditionUSCThresholdSplitNegativeMargin.lean"
source: "Elementary real order arithmetic; Ransford §§2.5–2.6 USC addition argument"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the numerical choice of a sufficiently negative first threshold"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered an explicit witness: r = b - s - 1, with `linarith` proving r + s < b; the bottom branch then uses EReal.bot_lt_coe"}, {"status": "needs-check", "date": "2026-07-15", "observation": "translated the explicit real-margin and bottom-comparison child into a standalone Lean atom; narrow verification pending"}, {"status": "proven", "date": "2026-07-15", "observation": "canonical narrow check passed with ./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3AdditionUSCThresholdSplitNegativeMargin.lean"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-strict-real-margin.md|A3-addition-strict-real-margin]]
- [[dependency-proofs/PT3/atoms/A3-addition-negative-real-threshold.md|A3-addition-negative-real-threshold]]

<!-- atom-query:graph-dependencies:end -->
























# A3 source child: negative threshold margin

## Statement

For real `s` and `b`, there is a real `r` such that `r + s < b`; for example,
choose `r < b - s`. If `u z = ⊥`, then `u z < (r : EReal)` for every real `r`.
Thus, after choosing a finite upper threshold `s` for `v z`, the first
threshold can be chosen so that `r + s < b` while still bounding `u z`.

## Recovered proof

Use the explicit witness `r = b - s - 1`. The inequality `r + s < b` is an
elementary `linarith` goal. For the bottom-valued summand, use
`EReal.bot_lt_coe` to obtain `⊥ < (r : EReal)`, then combine the two facts with
the finite EReal threshold child. This handles the bottom-valued summand in
the USC split; it does not handle the finite-valued branch.

## Smaller children

- instantiate `r := b - s - 1` and prove `r + s < b` by `linarith`;
- use `EReal.bot_lt_coe` for the bottom comparison;
- combine the result with the finite EReal threshold addition child.

## Status and Lean boundary

The generic numerical child is now formalized in
`PT3A3AdditionUSCThresholdSplitNegativeMargin.lean`; the adapter-specific
threshold neighborhood argument remains source-level.

Verification (canonical narrow check):

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3AdditionUSCThresholdSplitNegativeMargin.lean`

## Source correspondence

Ransford §§2.5–2.6; the elementary negative-threshold branch of the USC
addition argument.
