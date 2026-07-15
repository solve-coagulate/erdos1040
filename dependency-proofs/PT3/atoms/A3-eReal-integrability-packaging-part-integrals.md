---
id: "A3-eReal-integrability-packaging-part-integrals"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-eReal-norm-positive-negative-bound", "A3-eReal-integrability-packaging-part-integrals-measurable", "A3-finite-lintegral-addition"]
source: "Repository formalization ERealFiniteAE.lean; ENNReal lintegral monotonicity"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the finite sum of positive and negative part integrals before endpoint-safe norm packaging"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split branch measurability from lower-integral additivity and norm domination"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered A3-finite-lintegral-addition as the exact lower-integral reassembly child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-norm-positive-negative-bound.md|A3-eReal-norm-positive-negative-bound]]
- [[dependency-proofs/PT3/atoms/A3-eReal-integrability-packaging-part-integrals-measurable.md|A3-eReal-integrability-packaging-part-integrals-measurable]]
- [[dependency-proofs/PT3/atoms/A3-finite-lintegral-addition.md|A3-finite-lintegral-addition]]

<!-- atom-query:graph-dependencies:end -->



























# A3 source child: combine the two finite part integrals

## Statement

If the measurable nonnegative functions `p` and `n` satisfy
`∫⁻ p ∂μ < ∞` and `∫⁻ n ∂μ < ∞`, then

```text
∫⁻ x, p x + n x ∂μ < ∞.
```

## Recovered proof step

Use lower-integral additivity for nonnegative measurable functions and the
finite-addition theorem for `ℝ≥0∞`. The two hypotheses imply that the sum of
the two lower integrals is finite, hence the lower integral of the pointwise
sum is finite. Combined with the endpoint-safe inequality
`eRealNorm u ≤ p + n`, monotonicity yields finiteness of the norm integral.

## Smaller children

- measurability of the positive and negative part maps;
- the exact `lintegral_add_left`/`lintegral_add_right` hypotheses;
- finite addition in `ℝ≥0∞` and monotonicity of `lintegral`.

- [[dependency-proofs/PT3/atoms/A3-finite-lintegral-addition.md|A3-finite-lintegral-addition]]

## Status and Lean boundary

`source-needed-for-decomposition`: this is a source-to-project packaging
step, and the endpoint exceptional-set treatment still has to be joined to
the pointwise norm bound before a Lean atom can be stated faithfully.

## Source correspondence

This is the finite positive/negative-part reassembly step in the repository's
`ERealFiniteAE.lean` integrability interface.
