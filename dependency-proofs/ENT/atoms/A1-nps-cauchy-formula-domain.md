---
id: "A1-nps-cauchy-formula-domain"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-symmetric-cutoff-source", "A1-cutoff-dbar-source-interface"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the exact NPS finite-area Cauchy-transform formula and its source domain"}]
source: "NPS §6.1, pp. 25–26, formula (6.5) and the paragraph following it"
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-symmetric-cutoff-source.md|A1-symmetric-cutoff-source]]
- [[dependency-proofs/ENT/atoms/A1-cutoff-dbar-source-interface.md|A1-cutoff-dbar-source-interface]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: NPS Cauchy-transform formula and domain

## Statement

Let

```text
Π'  = {x + i y : x > 0, |y| ≤ 2π/3},
Π'' = {x + i y : x > −1, |y| ≤ 4π/3},
```

and let `χ` be the smooth cutoff from `A1-symmetric-cutoff-source`. Define

```text
F(ζ) = exp(exp ζ) ∂̄χ(ζ),
u(z) = (1/π) ∬_{Π'' \ Π'} F(ζ)/(z − ζ) dA(ζ),
E(z) = χ(z) exp(exp z) − u(z).
```

The integral is a finite-area integral over the transition layer, with the
singular value at `ζ = z` interpreted through local integrability (not by
assigning a pointwise value to the kernel). The intended source assertions
are that `u` is defined for every `z ∈ ℂ` and that its distributional
`∂̄`-derivative is `F`.

## Dependencies and smaller children

- `A1-symmetric-cutoff-source` supplies the regions, cutoff, and support;
- `A1-cutoff-dbar-source-interface` supplies the source regularity and
  support contract;
- `A1-cauchy-integral-split-interface` must specify the near-diagonal and
  far-field split used to define the integral;
- `A1-cauchy-transform-dbar-source` remains the separate distributional
  identity child.

## Source correspondence and status

This records the exact construction preceding the claimed entirety step; it
does not import NPS's conclusion. Lean is not yet appropriate because the
selected ENT formalization has no planar area integral or distributional
`∂̄` API.
