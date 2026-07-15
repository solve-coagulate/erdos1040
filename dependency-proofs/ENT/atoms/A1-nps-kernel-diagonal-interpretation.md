---
id: "A1-nps-kernel-diagonal-interpretation"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-near-diagonal-polar-integrability", "A1-cauchy-kernel-measurable-off-diagonal"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the diagonal convention needed to define the NPS Cauchy transform"}]
source: "NPS §6.1, p. 26, formula (6.5), with the local kernel estimate made explicit"
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-near-diagonal-polar-integrability.md|A1-cauchy-near-diagonal-polar-integrability]]
- [[dependency-proofs/ENT/atoms/A1-cauchy-kernel-measurable-off-diagonal.md|A1-cauchy-kernel-measurable-off-diagonal]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: diagonal convention for the Cauchy kernel

## Statement

For fixed `z ∈ ℂ`, the function

```text
ζ ↦ F(ζ)/(z − ζ)
```

is interpreted almost everywhere on the transition layer: its value at
`ζ = z` may be chosen arbitrarily, while the integral is defined by the
locally integrable representative obtained from the split
`|ζ-z| < 1` and `|ζ-z| ≥ 1`. The singular point is a planar null set, and
the local estimate for `1/|ζ-z|` makes the near piece finite.

Consequently, changing the kernel's value at the diagonal does not change
`u(z)`, but omitting the local-integrability argument would not justify the
formula.

## Dependencies and smaller children

- `A1-cauchy-near-diagonal-polar-integrability` supplies the polar bound;
- `A1-cauchy-kernel-measurable-off-diagonal` supplies measurability away from
  the diagonal;
- a planar singleton-null lemma and measurable-set splitting are still
  required to package the integral.

## Source correspondence and status

This makes explicit a hypothesis suppressed by the phrase “readily follows”
in the NPS boundedness discussion after (6.5). Lean is not yet appropriate:
the ENT package does not expose planar area measure or the corresponding
almost-everywhere Cauchy-kernel API.
