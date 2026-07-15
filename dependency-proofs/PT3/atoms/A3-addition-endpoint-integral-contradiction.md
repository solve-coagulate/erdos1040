---
id: "A3-addition-endpoint-integral-contradiction"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-eReal-integrability-endpoint-null", "A3-eReal-norm-endpoints", "A3-addition-endpoint-integral-infinite-level", "A3-positive-measure-infinite-level-lintegral"]
source: "Ransford §§2.5–2.6 addition theorem; repository eRealNorm endpoint convention"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the positive-measure endpoint-set contradiction from the four-set union argument"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "decomposed the contradiction into the positive-measure infinite-level lintegral lemma"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered A3-positive-measure-infinite-level-lintegral as the exact remaining measure-theoretic child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-integrability-endpoint-null.md|A3-eReal-integrability-endpoint-null]]
- [[dependency-proofs/PT3/atoms/A3-eReal-norm-endpoints.md|A3-eReal-norm-endpoints]]
- [[dependency-proofs/PT3/atoms/A3-addition-endpoint-integral-infinite-level.md|A3-addition-endpoint-integral-infinite-level]]
- [[dependency-proofs/PT3/atoms/A3-positive-measure-infinite-level-lintegral.md|A3-positive-measure-infinite-level-lintegral]]

<!-- atom-query:graph-dependencies:end -->







































# A3 source child: an integrable EReal norm has null endpoint levels

## Statement

Let `μ` be a measure and `f : α → EReal` measurable. If

```text
∫⁻ x, eRealNorm (f x) ∂μ < ∞,
```

then both `{x | f x = ⊥}` and `{x | f x = ⊤}` are `μ`-null.

## Recovered proof step

By the endpoint characterization, `eRealNorm (f x) = ∞` on either level set.
If one such set had positive measure, the integral of the nonnegative
extended-real function `eRealNorm ∘ f` would be `∞` by the integral lower
bound for a function that is infinite on a positive-measure set. This
contradicts the assumed finite integral. Apply the argument separately to the
bottom and top levels, then take their finite union when two summands occur.

## Smaller children

- measurability of each endpoint level set;
- the endpoint characterization for `eRealNorm`;
- the positive-measure/infinite-value integral lower bound;
- finite-union nullity.

- [[dependency-proofs/PT3/atoms/A3-positive-measure-infinite-level-lintegral.md|A3-positive-measure-infinite-level-lintegral]]

## Status and source obligation

`source-needed-for-decomposition`: the endpoint characterization is available
in the PT3 Lean layer, but the exact lower-bound theorem for `lintegral` under
the repository's hypotheses still has to be selected and applied.
