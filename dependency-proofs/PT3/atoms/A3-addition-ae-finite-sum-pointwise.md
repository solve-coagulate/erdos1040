---
id: "A3-addition-ae-finite-sum-pointwise"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-addition-finite-sum-endpoints"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3AdditionFinitePointwise.lean"
source: "Ransford §§2.5–2.6 addition theorem; PT3SubharmonicCore.circleMeanEReal"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the pointwise finite EReal-to-real addition identity off the endpoint union"}, {"status": "proven", "date": "2026-07-15", "observation": "formalized the finite EReal addition identity with EReal.toReal_add; canonical narrow check passed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-finite-sum-endpoints.md|A3-addition-finite-sum-endpoints]]

<!-- atom-query:graph-dependencies:end -->














# A3 source child: pointwise finite-sum identity

## Statement

If `x : ℂ → EReal` and `y : ℂ → EReal` avoid both endpoints at `z`, then

```text
(x z + y z).toReal = (x z).toReal + (y z).toReal.
```

## Recovered step

The endpoint exclusions make both values finite. Apply the finite-value
representative lemma from `A3-addition-finite-sum-endpoints`, then use the
`EReal.toReal` addition theorem and rewrite the representatives. This is a
pointwise statement; the measure-theoretic `ae_compl` lift remains in the
parent atom.

## Smaller children

- endpoint exclusion implies finiteness;
- finite `EReal` values equal the coercion of their `toReal` values;
- `EReal.toReal` preserves addition on finite summands.

## Status and verification

`proven`: the pointwise child is independent of the circle API; the endpoint
exclusions are explicit hypotheses.

Lean verification (canonical narrow check):

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3AdditionFinitePointwise.lean`
