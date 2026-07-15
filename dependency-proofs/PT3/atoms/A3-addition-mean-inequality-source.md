---
id: "A3-addition-mean-inequality-source"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-addition-circle-reassembly-source", "A3-addition-common-finite-point"]
source: "Ransford §§2.5–2.6 addition theorem; PT3SubharmonicCore.SubharmonicOn.mean_value"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the ordered-real addition of the two finite circle-mean inequalities"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-circle-reassembly-source.md|A3-addition-circle-reassembly-source]]
- [[dependency-proofs/PT3/atoms/A3-addition-common-finite-point.md|A3-addition-common-finite-point]]

<!-- atom-query:graph-dependencies:end -->







































# A3 source child: adding the finite mean inequalities

## Statement

Suppose the circle means of `u` and `v` are finite and

```text
u c ≤ circleMeanEReal u c R
v c ≤ circleMeanEReal v c R.
```

After the circle-mean reassembly identity and finite endpoint arithmetic, the
sum satisfies

```text
u c + v c ≤ circleMeanEReal (fun z ↦ u z + v z) c R.
```

## Recovered proof step

The finite-circle hypotheses make both means ordinary real values. At the
chosen center, the no-`+∞` hypotheses and the common-finite-point/singular
locus conditions ensure that the left-side addition is defined. Add the two
inequalities in the ordered real line, rewrite the right side using the
circle-mean reassembly atom, and coerce back to `EReal`.

## Smaller children

- finiteness of each signed circle mean;
- monotonicity of EReal addition on finite values;
- coercion of real addition into EReal;
- substitution of the circle-mean reassembly identity.

## Status and source obligation

`source-needed-for-decomposition`: this is elementary once the signed circle
mean has been packaged, but the finite-value interface for
`circleMeanEReal` is not yet a proved PT3 source theorem.
