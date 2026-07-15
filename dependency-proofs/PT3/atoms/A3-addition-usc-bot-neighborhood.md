---
id: "A3-addition-usc-bot-neighborhood"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-addition-singular-locus", "A3-addition-usc-threshold-split"]
source: "Ransford §§2.5–2.6; EReal upper-semicontinuity neighborhood formulation"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the bottom-valued branch of upper semicontinuity for an extended-real sum"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-singular-locus.md|A3-addition-singular-locus]]
- [[dependency-proofs/PT3/atoms/A3-addition-usc-threshold-split.md|A3-addition-usc-threshold-split]]

<!-- atom-query:graph-dependencies:end -->






































# A3 source child: USC at a bottom-valued sum

## Statement

Let `u` and `v` be upper semicontinuous `EReal`-valued functions, neither
taking `+∞`, and suppose `u z = -∞` or `v z = -∞`. Then the sum is `-∞` at
`z`, and for every finite real upper threshold `b` there is a neighborhood of
`z` on which `u w + v w < b`.

## Recovered proof step

Assume `u z = -∞`; the other case is symmetric. Upper semicontinuity of `u`
at `z` gives a neighborhood on which `u` lies below any prescribed finite
threshold `r`. Since `v` never equals `+∞`, its value at `z` has a finite real
upper bound `s`; upper semicontinuity gives a neighborhood on which `v ≤ s`.
Choose `r+s < b` and intersect the two neighborhoods. The endpoint addition
rule from `A3-addition-singular-locus` makes the pointwise sum well-defined,
and monotonicity of finite EReal addition gives the required bound.

## Smaller children

- the neighborhood definition of `UpperSemicontinuousAt` for `EReal`;
- finite upper-bound extraction from `v z ≠ +∞` (`A3-local-positive-point-bound`);
- finite real threshold splitting `r+s < b`.

## Status

`source-needed-for-decomposition`: the exact Mathlib neighborhood API and the
project’s subharmonicity wrapper remain to be matched; no Lean claim is made.

## Source correspondence

Ransford §§2.5–2.6; the extended-real upper-semicontinuity argument recovered
from the PT3 source proof.
