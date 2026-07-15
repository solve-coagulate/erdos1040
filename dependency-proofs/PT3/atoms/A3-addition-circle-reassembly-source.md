---
id: "A3-addition-circle-reassembly-source"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-addition-endpoint-nullity", "A3-addition-finite-sum-endpoints", "A3-addition-ae-finite-sum-replacement"]
source: "Ransford §§2.5–2.6 addition theorem; PT3SubharmonicCore.circleMeanEReal"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated signed-circle-integral reassembly after removing the four endpoint loci"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-endpoint-nullity.md|A3-addition-endpoint-nullity]]
- [[dependency-proofs/PT3/atoms/A3-addition-finite-sum-endpoints.md|A3-addition-finite-sum-endpoints]]
- [[dependency-proofs/PT3/atoms/A3-addition-ae-finite-sum-replacement.md|A3-addition-ae-finite-sum-replacement]]

<!-- atom-query:graph-dependencies:end -->







































# A3 source child: signed circle-mean reassembly

## Statement

For measurable `u v : ℂ → EReal` whose positive and negative parts have
finite circle integrals, and whose four endpoint loci are null for
`normalizedCircleMeasure c R`, the signed EReal circle mean of the pointwise
sum equals the sum of the two signed means:

```text
circleMeanEReal (fun z ↦ u z + v z) c R
  = circleMeanEReal u c R + circleMeanEReal v c R.
```

## Recovered proof step

Outside the union of the endpoint loci, `u` and `v` are real-valued and the
finite-sum endpoint lemma identifies the pointwise EReal sum with ordinary
finite addition. The union is null by `A3-addition-endpoint-nullity`, so the
positive and negative-part integrals may be changed on that union. Apply
linearity to the resulting real-valued integrands, then reassemble the signed
integrals. Finiteness rules out an undefined endpoint during reassembly.

## Smaller children

- measurability of the finite branches and their sum;
- a.e. replacement by finite real values off the endpoint union;
- linearity of the finite `ℝ` integral under the selected circle measure;
- the signed-EReal reassembly lemma.

## Status and source obligation

`source-needed-for-decomposition`: the repository has the endpoint arithmetic,
but not yet the selected signed-integral API assembled for
`circleMeanEReal`. This atom is the precise analytic obligation needed by
`A3-addition-mean-source`.
