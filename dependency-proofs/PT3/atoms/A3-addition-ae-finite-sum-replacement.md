---
id: "A3-addition-ae-finite-sum-replacement"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-addition-endpoint-union-null", "A3-addition-finite-sum-endpoints", "A3-addition-ae-finite-sum-pointwise"]
source: "Ransford §§2.5–2.6 addition theorem; PT3SubharmonicCore.circleMeanEReal"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the almost-everywhere finite-sum replacement before signed circle-integral linearity"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the exact proof interface: prove equality on Nᶜ, lift it with ae_compl from σ N = 0, then use EReal.toReal_add on finite summands"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split the pointwise finite-value identity into A3-addition-ae-finite-sum-pointwise"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-endpoint-union-null.md|A3-addition-endpoint-union-null]]
- [[dependency-proofs/PT3/atoms/A3-addition-finite-sum-endpoints.md|A3-addition-finite-sum-endpoints]]
- [[dependency-proofs/PT3/atoms/A3-addition-ae-finite-sum-pointwise.md|A3-addition-ae-finite-sum-pointwise]]

<!-- atom-query:graph-dependencies:end -->




































# A3 source child: finite-sum equality off endpoint loci

## Statement

Let `u v : ℂ → EReal` and let `N` be the union of the four endpoint level
sets of `u` and `v` on a circle measure `σ`. Outside `N`,

```text
(u z + v z).toReal = u z |>.toReal + v z |>.toReal.
```

Equivalently, the EReal sum agrees almost everywhere with the coercion of
ordinary real addition whenever `σ N = 0`.

## Recovered proof

For `z ∉ N`, both summands avoid `⊥` and `⊤`. The finite-sum endpoint atom
therefore identifies their EReal sum with the coercion of the sum of their
real representatives. Transfer this pointwise equality to an a.e. equality
using the complement filter supplied by `ae_compl` from `σ N = 0`. This is
the exact replacement required before applying linearity to the positive and
negative finite branches.

## Smaller children

- `ae_compl` for the null set `N`;
- extraction of the four endpoint exclusions from `z ∉ N`;
- `EReal.toReal` addition on finite values;
- the corresponding equality for the selected positive/negative branch
  integrands.

## Status and source obligation

`source-needed-for-decomposition`: the project has the endpoint arithmetic but
not yet the assembled circle-measure a.e. replacement and branch-composition
interface, so this is not marked as a Lean theorem.

## Source correspondence

This is the pointwise/a.e. bridge in the signed-circle reassembly step of the
Ransford §§2.5–2.6 addition argument.
@@
- [dependency-proofs/PT3/atoms/A3-addition-finite-sum-endpoints.md|A3-addition-finite-sum-endpoints]]
+ [[dependency-proofs/PT3/atoms/A3-addition-finite-sum-endpoints.md|A3-addition-finite-sum-endpoints]]
+ [[dependency-proofs/PT3/atoms/A3-addition-ae-finite-sum-pointwise.md|A3-addition-ae-finite-sum-pointwise]]
