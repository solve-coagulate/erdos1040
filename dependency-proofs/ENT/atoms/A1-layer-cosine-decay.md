---
id: "A1-layer-cosine-decay"
package: "ENT"
kind: "source"
status: "proven"
depends_on: ["A1-layer-modulus-identity", "A1-layer-cosine-interval-bound"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}, {"status": "proven", "observed": "2026-07-15", "observation": "closed the complex-modulus decay bridge from the cosine bound and passed the canonical narrow check"}]
lean_file: "formalization/Formalization/EHP/Dependencies/A1LayerModulusDecayBridge.lean"
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-layer-modulus-identity.md|A1-layer-modulus-identity]]
- [[dependency-proofs/ENT/atoms/A1-layer-cosine-interval-bound.md|A1-layer-cosine-interval-bound]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: uniform decay on the vertical transition layer

## Status

`proven`

## Statement

On the unbounded vertical transition part of the layer
`Π''\setminus Π'`, namely where `2π/3<|y|≤4π/3`, one has

\[
\cos y\le -\tfrac12,
\qquad
|\exp(\exp(x+iy))|\le \exp(-e^x/2).
\]

## Human proof

The interval `[-4π/3,-2π/3]∪[2π/3,4π/3]` lies around the points where cosine
is negative; its endpoint values are `-1/2` and the minimum is `-1`.
Monotonicity of cosine on the two relevant quarter intervals gives the stated
uniform bound. Combine it with the modulus identity from
`A1-layer-modulus-identity` and the positivity of `e^x`.

## Dependencies and smaller children

- the exact vertical transition intervals from `A1-cutoff-vertical-step`;
- `A1-layer-cosine-interval-bound` for the trigonometric inequality;
- monotonicity and endpoint values of cosine;
- `A1-layer-modulus-identity`;
- `A1-double-exponential-tail-integrability` for the one-dimensional tail;
- `A1-finite-width-tail-lift` for the bounded vertical width.

## Source correspondence

This is the “decays rapidly” estimate immediately following (6.5) in NPS
§6.1, p. 26. It isolates the trigonometric inequality from the later
near-diagonal Cauchy-kernel estimate.

## Lean proof and verification

The complex-valued pointwise estimate is formalized in
[`A1LayerModulusDecayBridge.lean`](../../../formalization/Formalization/EHP/Dependencies/A1LayerModulusDecayBridge.lean).
It combines the double-exponential modulus identity with the scalar
exponential decay inequality. The planar integrability and Cauchy-kernel
estimates remain separate source obligations.

Checked successfully with:

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1LayerModulusDecayBridge.lean
```
