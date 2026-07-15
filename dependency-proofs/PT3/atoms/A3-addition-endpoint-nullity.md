---
id: "A3-addition-endpoint-nullity"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-addition-single-endpoint-null", "A3-addition-endpoint-union-null"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3AdditionEndpointNullity.lean"
source: "Ransford §§2.5–2.6 addition theorem; dependency-proofs/PT3/atoms/A3-addition-mean-source.md"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the two endpoint-level nullity obligations on a finite circle before addition reassembly"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split the four-locus obligation through the single-function endpoint-null child"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "materialized the endpoint-locus union composition as a focused Lean child"}, {"status": "proven", "date": "2026-07-15", "observation": "canonical narrow check passed with ./scripts/check-lean-file.sh"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-single-endpoint-null.md|A3-addition-single-endpoint-null]]
- [[dependency-proofs/PT3/atoms/A3-addition-endpoint-union-null.md|A3-addition-endpoint-union-null]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 child: endpoint loci are null on an integrable circle

## Statement

Let `u : ℂ → EReal` be measurable on a circle with measure `σ`. If
`eRealNorm ∘ u` has finite `σ`-integral, then

```text
σ {z | u z = ⊥} = 0
σ {z | u z = ⊤} = 0.
```

For two such functions, the union of the four endpoint loci is null.

## Recovered proof step

On either endpoint level set, `eRealNorm (u z) = ∞` by the endpoint
characterization. A positive-measure endpoint set would therefore force the
nonnegative integral of `eRealNorm ∘ u` to be infinite, contradicting its
finiteness. Apply finite subadditivity to the four null sets for the union.
Outside that union both functions are finite, so their extended-real sum is
ordinary finite addition almost everywhere.

## Smaller children

- the integral contradiction for a measurable function equal to `∞` on a
  positive-measure set;
- finite-union nullity;
- a.e. finite endpoint addition and positive/negative-part reassembly.

## Dependencies

- `A3-eReal-integrability-endpoint-null`;
- finite-union nullity and the circle-integral endpoint convention.

## Status history

- 2026-07-15: `source-needed-for-decomposition` — recovered endpoint-level
  nullity before addition reassembly.

## Source correspondence

Ransford §§2.5–2.6 addition theorem, translated to the repository `eRealNorm`.

## Status

`proven`: the endpoint-level and finite-union children compose into the
four-locus nullity theorem under the repository's integrability predicate.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3AdditionEndpointNullity.lean`
