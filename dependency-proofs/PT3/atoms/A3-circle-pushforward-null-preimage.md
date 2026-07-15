---
id: "A3-circle-pushforward-null-preimage"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-finite-angle-set-lebesgue-null", "A3-circle-pushforward-evaluation", "A3-circle-pushforward-zero-scaling"]
source: "normalizedCircleMeasure pushforward definition"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the measurable-preimage pushforward formula needed to transfer angular nullity"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split out pushforward evaluation on measurable circle sets"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split out normalization-preserves-zero arithmetic as a one-way child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-finite-angle-set-lebesgue-null.md|A3-finite-angle-set-lebesgue-null]]
- [[dependency-proofs/PT3/atoms/A3-circle-pushforward-evaluation.md|A3-circle-pushforward-evaluation]]
- [[dependency-proofs/PT3/atoms/A3-circle-pushforward-zero-scaling.md|A3-circle-pushforward-zero-scaling]]

<!-- atom-query:graph-dependencies:end -->









# A3 source child: nullity under the normalized circle pushforward

## Statement

Let `p : I → ℂ` be the selected circle parametrization and let the circle
measure be the normalized pushforward of Lebesgue measure on `I`. For a
measurable circle set `B`, if `p ⁻¹' B` is Lebesgue-null, then `B` is
null for the normalized circle measure.

## Recovered proof

Evaluate the pushforward measure on `B`: by the pushforward evaluation formula
it is the normalized Lebesgue measure of `p ⁻¹' B`. A zero numerator remains
zero after multiplication by the positive normalizing constant. This is the
adapter-safe preimage formulation; it avoids assuming that the image of a
null set is measurable.

## Smaller children

- measurability of `B` and of the parametrization;
- the pushforward evaluation formula on measurable sets;
- normalization preserves a zero measure.

## Status and Lean boundary

`source-needed-for-decomposition`: the repository has not fixed the exact
definition or measurable-space wrapper for `normalizedCircleMeasure`.

## Source correspondence

This is the measure-transfer step in
`A3-logarithmic-circle-pole-pushforward-null`.
