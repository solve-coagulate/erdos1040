---
id: "A3-circle-pushforward-zero-scaling"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-circle-pushforward-evaluation"]
source: "ENNReal/scalar measure arithmetic"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated preservation of nullity under the circle-measure normalization"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-circle-pushforward-evaluation.md|A3-circle-pushforward-evaluation]]

<!-- atom-query:graph-dependencies:end -->




# A3 source child: normalization preserves a null preimage

## Statement

For the positive finite normalization constant `c`,

```text
ν (p ⁻¹' B) = 0  ⟹  c • ν (p ⁻¹' B) = 0.
```

Consequently, the normalized pushforward circle measure of `B` is zero when
the measurable preimage is null.

## Recovered proof step

Rewrite the circle measure using the pushforward-evaluation child. Substitute
the zero preimage measure and simplify scalar multiplication by zero. No
positivity lower bound for `c` is needed for this direction; positivity only
belongs to the converse implication, if one is later required.

## Remaining API obligation

Match the scalar type used by the normalized measure (`ℝ≥0∞` measure scaling
or the repository’s named normalization) and use its zero-scaling theorem.
Keep this child one-way, since the parent only needs transfer of nullity.

## Source correspondence

`PT3SubharmonicCore.normalizedCircleMeasure` already packages the measure as a
positive scalar multiple of a pushforward. The remaining citation is the
measure-scaling arithmetic, namely `Measure.smul_apply` together with the
usual zero-scaling simplification for measures.

## Status

`source-needed-for-decomposition`.
