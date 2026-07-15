---
id: "A3-addition-endpoint-integral-infinite-level"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-eReal-integrability-endpoint-null", "A3-eReal-norm-endpoints", "A3-addition-endpoint-infinite-level-restriction", "A3-addition-endpoint-infinite-level-indicator-top"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3AdditionEndpointIntegralInfiniteLevel.lean"
source: "Ransford §§2.5–2.6; Mathlib lintegral positive-measure infinite-value bound"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the measure-theoretic contradiction used for one endpoint level"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split the contradiction into restriction monotonicity and the positive-measure top-indicator evaluation"}, {"status": "proven", "date": "2026-07-15", "observation": "canonical narrow check passed with ./scripts/check-lean-file.sh"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-integrability-endpoint-null.md|A3-eReal-integrability-endpoint-null]]
- [[dependency-proofs/PT3/atoms/A3-eReal-norm-endpoints.md|A3-eReal-norm-endpoints]]
- [[dependency-proofs/PT3/atoms/A3-addition-endpoint-infinite-level-restriction.md|A3-addition-endpoint-infinite-level-restriction]]
- [[dependency-proofs/PT3/atoms/A3-addition-endpoint-infinite-level-indicator-top.md|A3-addition-endpoint-infinite-level-indicator-top]]

<!-- atom-query:graph-dependencies:end -->






































# A3 source child: infinite norm on a positive-measure level

## Statement

For measurable `g : α → ℝ≥0∞`, if `g x = ∞` on a measurable set `s` with
`μ s ≠ 0`, then `∫⁻ x, g x ∂μ = ∞`.

## Recovered proof step

Restrict the integral to `s`. Monotonicity of the lower integral gives
`∫⁻ g ≥ ∫⁻ (s.indicator (fun _ => ∞))`. The latter is `∞` because the set has
positive measure. Applying this to `g = eRealNorm ∘ f` and using the endpoint
identity proves that either endpoint level of `f` must be null whenever the
norm integral is finite.

## Smaller children

- measurability of the endpoint level and indicator;
- the restricted-measure monotonicity lemma for `lintegral`;
- `lintegral_const_top` under a nonzero measure.

## Status

`proven`: the positive-measure endpoint level forces an infinite norm integral;
the standalone Lean theorem and all endpoint-integral children pass the exact
narrow checker.

## Source correspondence

Ransford §§2.5–2.6; the repository's Mathlib-facing `lintegral` measure step.
