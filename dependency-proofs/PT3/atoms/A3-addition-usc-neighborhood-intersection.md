---
id: "A3-addition-usc-neighborhood-intersection"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-addition-usc-finite-thresholds", "A3-addition-usc-neighborhood-intersection-basic", "A3-addition-usc-neighborhood-estimate"]
source: "Ransford §§2.5–2.6; PT3SubharmonicCore upper-semicontinuity convention"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the topological intersection step in the finite-valued USC addition branch"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split neighborhood-filter intersection from the subsequent finite EReal addition estimate"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recorded the pointwise sum estimate as A3-addition-usc-neighborhood-estimate"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-usc-finite-thresholds.md|A3-addition-usc-finite-thresholds]]
- [[dependency-proofs/PT3/atoms/A3-addition-usc-neighborhood-intersection-basic.md|A3-addition-usc-neighborhood-intersection-basic]]
- [[dependency-proofs/PT3/atoms/A3-addition-usc-neighborhood-estimate.md|A3-addition-usc-neighborhood-estimate]]

<!-- atom-query:graph-dependencies:end -->



























# A3 source child: intersect two strict upper neighborhoods

## Statement

If the upper-semicontinuity hypotheses provide neighborhoods `U` and `V` of
`z` on which `u < r` and `v < s`, then `U ∩ V` is a neighborhood of `z` on
which `u + v < r + s`, provided the finite EReal addition branch applies.

## Recovered proof step

Take the intersection of the two neighborhood witnesses. It contains `z`
because each witness does. On the intersection, apply monotonicity of EReal
addition to the strict threshold inequalities, using the finite-threshold
child to avoid the ambiguous `⊤ + ⊥` branch. This is the exact topological
assembly suppressed in the USC addition argument.

## Smaller children

- neighborhood intersection preserves the `nhdsWithin`/open-set witness;
- strict EReal addition under finite thresholds;
- conversion of the resulting pointwise bound to the selected USC predicate.

## Status and Lean boundary

`source-needed-for-decomposition`: the project’s `SubharmonicOn` record stores
the USC condition as a source-facing proposition, so the precise neighborhood
interface must be fixed before a standalone Lean atom is appropriate.

## Source correspondence

This is the neighborhood-intersection substep in the upper-semicontinuity
branch of the Ransford §§2.5–2.6 addition argument.
