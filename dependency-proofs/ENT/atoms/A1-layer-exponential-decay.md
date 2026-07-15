---
id: "A1-layer-exponential-decay"
package: "ENT"
kind: "lean"
status: "proven"
depends_on: ["A1-layer-cosine-interval-bound"]
history: [{"status": "proven", "observed": "2026-07-15", "observation": "formalized the scalar exponential decay consequence of the cosine bound and passed the canonical narrow check"}]
lean_file: "formalization/Formalization/EHP/Dependencies/A1LayerExponentialDecay.lean"
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-layer-cosine-interval-bound.md|A1-layer-cosine-interval-bound]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 atom: scalar exponential decay on the transition layer

## Status

`proven`

## Statement

If `cos y ≤ -1/2`, then

```text
exp(exp x * cos y) ≤ exp(-exp x / 2).
```

This is the scalar real-analysis consequence used after the modulus identity;
the complex modulus bridge remains a separate child.

## Dependencies and proof

The proof multiplies the cosine inequality by the nonnegative factor `exp x`,
then applies monotonicity of the real exponential and normalizes the scalar
expression.

## Verification

Checked successfully with:

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1LayerExponentialDecay.lean
```
