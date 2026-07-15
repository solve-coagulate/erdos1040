---
id: "A3-circle-pushforward-evaluation"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: []
source: "Mathlib MeasureTheory.Measure.map_apply"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated evaluation of the normalized circle pushforward on a measurable set"}]
---

# A3 source child: evaluate the circle pushforward

## Statement

If `p : I → ℂ` is measurable and `ν` is the angular parameter measure, then
for measurable `B ⊆ ℂ`, the normalized circle measure satisfies

```text
circleMeasure B = c • ν (p ⁻¹' B)
```

for the fixed positive normalization constant `c`.

## Recovered proof step

Unfold the selected circle measure as a scalar multiple of the pushforward
measure. Apply the map/pushforward evaluation theorem to `B`; measurability of
`B` and `p` supplies the hypotheses. This is the exact equality needed before
transferring a null preimage to circle nullity.

## Remaining API obligation

Identify whether the project uses `Measure.map`, `Measure.map_apply`, or a
named normalized-circle definition, and record the exact scalar action on
measures. The argument must not use an image-of-null-set assertion.

## Source correspondence

`PT3SubharmonicCore.normalizedCircleMeasure` fixes the normalized pushforward
definition, and `Measure.map_apply_of_aemeasurable` is the evaluation theorem
that turns that definition into the measurable-set formula. This is the
evaluation step used by `A3-circle-pushforward-null-preimage`.

## Status

`source-needed-for-decomposition`.
