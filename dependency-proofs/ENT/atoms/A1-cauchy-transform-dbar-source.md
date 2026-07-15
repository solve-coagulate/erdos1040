---
id: "A1-cauchy-transform-dbar-source"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-transform-bounded-source", "A1-cauchy-dbar-sign-normalization"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-transform-bounded-source.md|A1-cauchy-transform-bounded-source]]
- [[dependency-proofs/ENT/atoms/A1-cauchy-dbar-sign-normalization.md|A1-cauchy-dbar-sign-normalization]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: normalized Cauchy-transform identity

## Status

`source-needed-for-decomposition`

## Statement

With `F(ζ) = exp(exp ζ) ∂̄χ(ζ)` and

```text
u(z) = (1/π) ∬ F(ζ)/(z−ζ) dA(ζ),
```

the distributional identity required by NPS is

```text
∂̄u = F.
```

## Human proof decomposition

This is the fundamental solution identity for the planar Cauchy kernel,
obtained by testing against a compactly supported smooth function and using
`∂̄(1/(π z)) = δ₀`. The layer-majorant atom supplies the absolute/local
integrability needed to define the pairing and justify Fubini or a cutoff
approximation. The normalization `1/π` must be retained exactly.

## Dependencies and smaller children

- `A1-symmetric-cutoff-source` for the definition and support of `∂̄χ`;
- `A1-layer-majorant-source` for local integrability;
- the distributional fundamental-solution theorem for `∂̄` on `ℂ`;
- a compactly supported test-function approximation removing the diagonal.

This is a source-recovery node, not an opaque invocation of “standard
Cauchy theory”; the precise theorem and hypotheses remain to be selected.

## Source correspondence

NPS §6.1, p. 26, the sentence asserting `∂̄u = exp(exp z)∂̄χ`; recursive
audit node 2c.

## Verification

No Lean check: the formalization currently has no distributional `∂̄` or
planar Cauchy-transform interface for this statement.
