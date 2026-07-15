---
id: "A3-addition-usc-neighborhood-estimate"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-addition-usc-finite-thresholds", "A3-addition-usc-neighborhood-intersection-basic"]
source: "Ransford §§2.5–2.6; PT3SubharmonicCore upper-semicontinuity convention"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the pointwise finite-EReal estimate on the intersected USC neighborhoods"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-usc-finite-thresholds.md|A3-addition-usc-finite-thresholds]]
- [[dependency-proofs/PT3/atoms/A3-addition-usc-neighborhood-intersection-basic.md|A3-addition-usc-neighborhood-intersection-basic]]

<!-- atom-query:graph-dependencies:end -->














# A3 source child: sum estimate on an intersected neighborhood

## Statement

Assume `u w < r` and `v w < s` on a neighborhood of `z`, with finite real
`r,s` satisfying `r + s < b`, and assume the pointwise sum is defined. Then
`u w + v w < b` on the intersection neighborhood.

## Recovered step

Use the basic neighborhood intersection child to obtain one neighborhood where
both bounds hold. Monotonicity of finite `EReal` addition gives
`u w + v w ≤ (r : EReal) + (s : EReal)`, and the strict finite threshold
child transports `r + s < b` back to `EReal`.

## Smaller children

- pointwise membership in the neighborhood intersection;
- monotonicity of EReal addition under the no-undefined-endpoint condition;
- strict coercion of the real inequality `r + s < b`.

## Status and source obligation

`source-needed-for-decomposition`: the exact no-undefined-endpoint hypothesis
must be matched to the PT3 sum convention.
