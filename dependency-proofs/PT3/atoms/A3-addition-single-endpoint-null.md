---
id: "A3-addition-single-endpoint-null"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-eReal-integrability-endpoint-null"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3AdditionSingleEndpointNull.lean"
source: "Ransford §§2.5–2.6 addition theorem; repository eRealNorm endpoint convention"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated one endpoint level from the four-locus circle nullity obligation"}, {"status": "proven", "date": "2026-07-15", "observation": "packaged both endpoint level nullities from the verified finite-a.e. exclusion theorem"}, {"status": "needs-check", "date": "2026-07-15", "observation": "independent narrow verification found parse errors and an invalid ae_iff rewrite; the Lean promotion is not currently valid"}, {"status": "proven", "date": "2026-07-15", "observation": "added the ENNReal scope and converted endpoint a.e. exclusions with the canonical ae_iff form; narrow check passed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-integrability-endpoint-null.md|A3-eReal-integrability-endpoint-null]]

<!-- atom-query:graph-dependencies:end -->




































# A3 source child: one endpoint level is circle-null

## Statement

Let `u : ℂ → EReal` be measurable for the normalized circle measure
`σ = normalizedCircleMeasure c R`. If the extended-real norm integral of `u`
is finite, then each individual endpoint level is null:

```text
σ {z | u z = -∞} = 0
σ {z | u z = +∞} = 0.
```

## Recovered proof

The proven finite-norm-a.e. endpoint-exclusion result gives
`∀ᵐ z ∂σ, u z ≠ -∞ ∧ u z ≠ +∞`. Projecting the conjunction gives the
corresponding `ae` exclusion for either endpoint. Convert `ae` exclusion to
nullity of the level set using the exact measurable-set API for the selected
circle measure. The endpoint characterization of `eRealNorm` is the only
extended-real arithmetic used.

## Smaller children

- measurability of `{z | u z = endpoint}` under `σ`;
- projection of the finite-a.e. conjunction to one endpoint;
- the `ae`-to-measure-zero conversion for a measurable level set.

## Status and source obligation

`proven`: the generic measure-theoretic endpoint-level nullity theorem is
checked independently of the circle-measure adapter, so it applies directly
to normalized circle measures.

## Source correspondence

This is the one-function endpoint step used twice in
`A3-addition-endpoint-nullity`; it is the measure-theoretic translation of the
finite-circle part of the Ransford §§2.5–2.6 addition argument.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3AdditionSingleEndpointNull.lean`
