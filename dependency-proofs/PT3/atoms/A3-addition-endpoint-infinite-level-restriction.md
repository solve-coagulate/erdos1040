---
id: "A3-addition-endpoint-infinite-level-restriction"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-addition-endpoint-indicator-le", "A3-addition-endpoint-lintegral-monotonicity"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3AdditionEndpointInfiniteLevelRestriction.lean"
source: "Mathlib MeasureTheory integral monotonicity API; A3-addition-endpoint-integral-infinite-level"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the restriction/indicator monotonicity step for a positive-measure infinite level"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "decomposed the pointwise comparison into A3-addition-endpoint-indicator-le"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "decomposed the integral comparison into the separate A3-addition-endpoint-lintegral-monotonicity child"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the exact monotonicity bridge: lintegral_mono' applied to Eventually.of_forall indicator_top_le"}, {"status": "proven", "date": "2026-07-15", "observation": "canonical narrow check passed with ./scripts/check-lean-file.sh"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-endpoint-indicator-le.md|A3-addition-endpoint-indicator-le]]
- [[dependency-proofs/PT3/atoms/A3-addition-endpoint-lintegral-monotonicity.md|A3-addition-endpoint-lintegral-monotonicity]]

<!-- atom-query:graph-dependencies:end -->
























# A3 source child: restrict the lower-integral comparison to an endpoint set

## Statement

For measurable `g : α → ℝ≥0∞` and measurable `s`, if `g x = ∞` on `s`, then
the whole-space lower integral dominates the lower integral of the function
which is `∞` on `s` and `0` off `s`:

```text
∫⁻ x, g x ∂μ ≥ ∫⁻ x, s.indicator (fun _ => ∞) x ∂μ.
```

## Recovered proof step

Use the proven pointwise inequality `s.indicator (fun _ => ∞) ≤ g`. Convert
it to the a.e. form expected by `MeasureTheory.lintegral_mono'` with
`Filter.Eventually.of_forall`; this yields the comparison directly. No
integrability assumption is used, and measurability is not needed by this
monotonicity lemma itself.

## Smaller children

- the pointwise indicator inequality from the equality `g = ∞` on `s`;
- `MeasureTheory.lintegral_mono'` with `Filter.Eventually.of_forall`;
- the separate evaluation of the indicator's lower integral.

## Status and Lean boundary

`source-needed-for-decomposition`: the comparison is mathematically
elementary, but the exact indicator measurability and lower-integral API have
not yet been checked in a standalone atom.

## Source correspondence

This is the restriction-monotonicity substep of the positive-measure endpoint
contradiction in Ransford §§2.5–2.6, expressed through the repository's
`ENNReal` lower integral.
