---
id: "A1-cauchy-layer-restriction"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-unit-disk-polar-evaluation"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered monotonicity under restricting the unit disk to the transition layer"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-unit-disk-polar-evaluation.md|A1-cauchy-unit-disk-polar-evaluation]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: restriction to the transition layer

## Statement

If `L ⊆ ℂ` is measurable and `M₀≥0`, then for every `z`

```text
∫_{L ∩ {w : |w-z|<1}} M₀ / |w-z| dA(w) ≤ 2π M₀.
```

In particular, a bounded layer density has a uniform near-diagonal Cauchy
bound after the `1/π` normalization.

## Human proof

The integrand is nonnegative. The restricted disk integral is at most the
full unit-disk integral by monotonicity of the Lebesgue integral. Pulling out
the constant `M₀` and applying `A1-cauchy-unit-disk-polar-evaluation` gives
`M₀·2π`. The estimate is independent of both `z` and the shape of `L`.

## Dependencies and smaller children

- `A1-cauchy-unit-disk-polar-evaluation`;
- measurability of `L` and the kernel;
- monotonicity and homogeneity of the nonnegative Lebesgue integral.

## Source correspondence and verification

This is the comparison step suppressed in the near-diagonal part of the
boundedness assertion after NPS (6.5), §6.1, p. 26. No Lean check is
appropriate until planar area measure and measurable transition sets are
part of the ENT formalization.
