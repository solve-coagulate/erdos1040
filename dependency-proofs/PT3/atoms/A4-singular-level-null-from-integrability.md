---
id: "A4-singular-level-null-from-integrability"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-eReal-integrability-ae-finite-norm", "A3-eReal-norm-finite-iff"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A4SingularLevelNullFromIntegrability.lean"
source: "formalization/Formalization/EHP/Dependencies/ERealFiniteAE.lean; measure-theoretic level-set argument"
history: [
  {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the exact local singular-level nullity step from the proven finite-a.e. EReal norm lemma"},
  {"status": "proven", "date": "2026-07-15", "observation": "formalized the level-set nullity consequence from finite `eRealNorm` integrability; narrow check `./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A4SingularLevelNullFromIntegrability.lean` exited 0"}
]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-integrability-ae-finite-norm.md|A3-eReal-integrability-ae-finite-norm]]
- [[dependency-proofs/PT3/atoms/A3-eReal-norm-finite-iff.md|A3-eReal-norm-finite-iff]]

<!-- atom-query:graph-dependencies:end -->
















































# A4 child: the `-∞` level is null on an integrability region

## Statement

Let `μ` be a measure and `u : α → EReal`. If `u` has finite extended-real
norm integral under `μ`, then `μ {x | u x = -∞} = 0`.

## Recovered proof

The finite-norm-a.e. theorem gives, outside a `μ`-null set,
`u x ≠ ⊥ ∧ u x ≠ ⊤`. Hence the `⊥` level set is contained in that null
exceptional set. Use the endpoint equivalence for `eRealNorm` only to expose
the `⊥` branch; no pointwise real logarithm or totalized `log 0` convention is
involved. Measurability of the level set is needed if the final Lean
statement uses `μ` rather than outer measure.

## Smaller children

- convert an `ae` conjunction into containment of the endpoint level set in
  an `ae`-null set;
- apply `measure_mono_null` (or the exact restricted-measure null-set lemma).

## Source correspondence

This is the measure-theoretic consequence used after the local-integrability
theorem in Ransford §§2.5–2.6. The repository's
`finite_ae_of_eRealLIntegrable` is the reusable formal component; this atom
records the missing level-set packaging needed by A4.

## Status

`proven`: the endpoint level set is null by `finite_ae_of_eRealLIntegrable`
and the `ae_iff` measure-zero conversion.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A4SingularLevelNullFromIntegrability.lean`
