---
id: "A1-cauchy-dbar-sign-normalization"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-fundamental-solution-test-function"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-fundamental-solution-test-function.md|A1-cauchy-fundamental-solution-test-function]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: normalized Cauchy-transform identity

## Status

`source-needed-for-decomposition`

## Statement

With the source convention

```text
u(z) = (1/π) ∫ F(w)/(z-w) dA(w),
F = exp(exp w) ∂̄χ(w),
```

the transform satisfies `∂̄u = F` in distributions, with the sign and
normalization fixed by

```text
∂̄ (1/(π z)) = δ_0.
```

## Human proof decomposition

For a compactly supported smooth test function φ, remove a disk of radius
ε around the singularity, integrate by parts on the punctured domain, and
let ε→0. The outer boundary vanishes by compact support; the inner circle
converges to the evaluation term. Local integrability of `1/|z|` justifies the
limit. This fixes the sign before applying the identity to `F`.

## Dependencies and smaller children

- `A1-cauchy-near-diagonal-polar-integrability`;
- a distributional ∂̄ definition and test-function pairing;
- punctured-domain Stokes/integration by parts;
- the oriented circle boundary calculation;
- compact support and local integrability of `F`.

## Source correspondence and verification

This is the compressed assertion immediately after NPS (6.5), §6.1, p. 26.
No Lean check is appropriate: no distributional ∂̄ or planar Stokes API is
present in the ENT formalization.
