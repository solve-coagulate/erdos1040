---
id: "A1-cauchy-near-diagonal-estimate"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-near-diagonal-polar-integrability", "A1-cauchy-near-diagonal-constant-comparison"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-near-diagonal-polar-integrability.md|A1-cauchy-near-diagonal-polar-integrability]]
- [[dependency-proofs/ENT/atoms/A1-cauchy-near-diagonal-constant-comparison.md|A1-cauchy-near-diagonal-constant-comparison]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: uniform near-diagonal Cauchy-kernel estimate

## Status

`source-needed-for-decomposition`

## Statement

For every `z ∈ ℂ`, the local part of the NPS transform obeys

```text
∫_{|ζ-z|<1} M(ζ) / |z-ζ| dA(ζ) ≤ C_near,
```

where `M` is the layer majorant for
`|exp(exp ζ) ∂̄χ(ζ)|`, and `C_near` is independent of `z`.

## Human proof decomposition

On a compact transition subregion, bound `M` by its maximum and translate to
the unit disk, whose kernel integral is
`∫_{|w|<1} |w|⁻¹ dA(w)=2π`. On the unbounded vertical transition, use the
decay majorant from `A1-layer-majorant-source` and split the translated unit
disk into bounded-`x` and large-`x` pieces. The latter is dominated by the
integrable decay tail; a finite overlap bound for the transition strip gives a
constant independent of the center `z`.

## Dependencies and smaller children

- `A1-layer-majorant-source`;
- the polar-coordinate computation of `1/|w|` on the unit disk;
- a uniform translation/overlap lemma for the vertical transition strip;
- integrability of `x ↦ exp(-exp(x)/2)` on the positive half-line.

## Source correspondence

This supplies the near-diagonal part of the “boundedness readily follows”
sentence after (6.5) in NPS §6.1, p. 26.

## Verification

No Lean check: the project has no planar Lebesgue-coordinate packaging for
the transition layer or the translated singular kernel. The source estimate
must be closed before the bounded-transform atom can be promoted.
