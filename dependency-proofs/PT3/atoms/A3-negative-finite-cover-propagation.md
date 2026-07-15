---
id: "A3-negative-finite-cover-propagation"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-negative-circle-tonelli"]
source: "dependency-proofs/PT3/atoms/A3-negative-part-disk-source.md"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated finite-cover propagation from disk-local estimates to compact subsets"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the finite-subcover inequality and separated overlap, restriction, and finite-sum children"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-negative-circle-tonelli.md|A3-negative-circle-tonelli]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 child: propagate disk-local negative-part bounds

## Statement

If every point of a compact subset `K ⊂ Ω` has a smaller closed disk on which
the negative part of a subharmonic function has finite area integral, then a
finite subcover of `K` gives finite negative-part integral on `K`.

## Recovered proof step

Use compactness to select finitely many disks, enlarge their integrals to the
finite union, and apply monotonicity under restriction. This is the finite
cover step after the circle-to-area estimate; it does not supply the local
circle estimate itself.

## Exact recovered decomposition

Choose a finite subcover `D₁, ..., Dₙ` of `K`. Pointwise,

```text
1_K u⁻ ≤ ∑ j : Fin n, 1_{Dⱼ} u⁻,
```

because every point of `K` belongs to at least one selected disk. Monotonicity
and finite subadditivity of the nonnegative integral then give
`∫⁻_K u⁻ ≤ ∑ j ∫⁻_{Dⱼ} u⁻ < ∞`. Restriction monotonicity converts this
estimate to the chosen local-integrability formulation. The argument is
independent of the circle estimate itself.

Smaller children: compact finite-subcover; the indicator inequality for a
finite union of measurable disks; finite subadditivity of the `ℝ≥0∞` integral;
and restriction monotonicity/conversion to the local-integrability API.

## Dependencies

- `A3-negative-circle-tonelli`;
- compact finite-subcover theorem;
- monotonicity and finite subadditivity of nonnegative integrals.

## Source correspondence

This is the finite-cover step isolated from the cited local-integrability
record in `A3-negative-part-disk-source`.

## Status

`source-needed-for-decomposition`: the exact compact-subset and restriction
interfaces remain to be matched to the project definitions.
