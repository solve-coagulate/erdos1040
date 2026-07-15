---
id: "A1-cauchy-far-field-estimate"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-far-field-integrable-majorant"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split the far-field kernel comparison into an elementary child"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "refined the comparison into an integrable far-field majorant"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-far-field-integrable-majorant.md|A1-far-field-integrable-majorant]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: far-field Cauchy-transform estimate

## Status

`source-needed-for-decomposition`

## Statement

For the same layer majorant `M`, the far part of the NPS transform satisfies

```text
∫_{|ζ-z|≥1} M(ζ) / |z-ζ| dA(ζ) ≤ C_far
```

for every `z ∈ ℂ`, with `C_far` independent of `z`.

## Human proof decomposition

On `|ζ-z|≥1`, replace the Cauchy kernel by `1`. The compact horizontal
transition contributes a finite area-times-supremum bound. On the unbounded
vertical transition, use `cos(Im ζ) ≤ -1/2` and the identity in
`A1-layer-modulus-identity` to dominate by
`exp(-exp(Re ζ)/2)`. Integrating this one-dimensional tail over the bounded
vertical width gives a finite constant. The bound is uniform in `z` because
the far-field replacement removed the center from the majorant integral.

## Dependencies and smaller children

- `A1-layer-majorant-source`;
- `A1-layer-cosine-decay`;
- finite measure of the bounded horizontal transition piece;
- integrability of `exp(-exp x/2)` on `[0,∞)`;
- the finite vertical width of `Π''`.

## Source correspondence

This is the far-field half of the boundedness assertion for `u` following
NPS (6.5), §6.1, p. 26.

## Verification

No Lean check: the required two-dimensional source measure and transition
layer decomposition are not part of the current ENT formalization.
