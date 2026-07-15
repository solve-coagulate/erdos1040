---
id: "A1-vertical-even-profile-source"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-horizontal-bump-source", "A1-vertical-profile-derivative-support"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "recovered even vertical cutoff construction"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split derivative support and boundedness into a child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-horizontal-bump-source.md|A1-horizontal-bump-source]]
- [[dependency-proofs/ENT/atoms/A1-vertical-profile-derivative-support.md|A1-vertical-profile-derivative-support]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: vertical even profile

## Status

`source-needed-for-decomposition`

## Statement

There is an even `C∞` function `b : ℝ → [0,1]` equal to `1` on
`[-2π/3,2π/3]` and equal to `0` outside `[-4π/3,4π/3]`, with derivative
bounded and supported in the two transition intervals.

## Human proof

Translate and rescale the normalized horizontal bump to a smooth step in the
variable `|y|` between `2π/3` and `4π/3`, then make it even. The profile is
constant near zero, so the apparent absolute-value corner is irrelevant to
smoothness. The chain rule transports the derivative support to the two
transition intervals, and compact support gives bounded derivative.

## Dependencies and smaller children

- `A1-horizontal-bump-source`;
- smooth composition with `y²` (or an even smooth extension lemma);
- chain rule and compact-support boundedness.

## Source correspondence

This is the vertical factor in the conjugation-symmetric cutoff of NPS
Section 6.1, pp. 25–26.

## Verification

No Lean check: no smooth coordinate-cutoff or derivative-support predicate is
present in the selected ENT formalization package.
