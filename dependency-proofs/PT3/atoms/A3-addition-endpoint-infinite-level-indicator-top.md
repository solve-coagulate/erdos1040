---
id: "A3-addition-endpoint-infinite-level-indicator-top"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-addition-endpoint-restrict-univ-nonzero", "A3-addition-endpoint-constant-top-lintegral", "A3-addition-endpoint-indicator-restrict"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3AdditionEndpointInfiniteLevelIndicatorTop.lean"
source: "Mathlib MeasureTheory.Measure.Basic; A3-addition-endpoint-integral-infinite-level"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the constant-top indicator evaluation that turns positive measure into an infinite lower integral"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "decomposed the evaluation into restriction nonzeroness, constant-top integration, and indicator restriction"}, {"status": "proven", "date": "2026-07-15", "observation": "canonical narrow check passed with ./scripts/check-lean-file.sh"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-endpoint-restrict-univ-nonzero.md|A3-addition-endpoint-restrict-univ-nonzero]]
- [[dependency-proofs/PT3/atoms/A3-addition-endpoint-constant-top-lintegral.md|A3-addition-endpoint-constant-top-lintegral]]
- [[dependency-proofs/PT3/atoms/A3-addition-endpoint-indicator-restrict.md|A3-addition-endpoint-indicator-restrict]]

<!-- atom-query:graph-dependencies:end -->



























# A3 source child: the top indicator has infinite lower integral

## Statement

For measurable `s` with `μ s ≠ 0`,

```text
∫⁻ x, s.indicator (fun _ => ∞) x ∂μ = ∞.
```

## Recovered proof step

Rewrite the indicator integral using restriction to `s`; on the restricted
measure the integrand is the constant `∞`. The constant-top lower-integral
formula evaluates it as `∞` exactly when the restricted measure is nonzero.
This is the missing terminal step in the positive-measure endpoint
contradiction.

## Smaller children

- `μ s ≠ 0` iff `(μ.restrict s) univ ≠ 0`;
- the constant-`∞` `lintegral` formula under a nonzero measure;
- the indicator-to-restricted-measure rewrite.

## Status and Lean boundary

`source-needed-for-decomposition`: the exact theorem names and measurable-set
side conditions remain to be matched to the pinned Mathlib API.

## Source correspondence

This is the constant-top lower-integral substep of the endpoint contradiction
in Ransford §§2.5–2.6.
