---
id: "A3-eReal-integrability-endpoint-null"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-eReal-integrability-ae-finite-norm", "A3-eReal-integrability-endpoint-equivalence-application"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3ERealIntegrabilityEndpointNull.lean"
source: "Repository formalization ERealFiniteAE.lean"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the finite-norm-a.e. endpoint-nullity step from finite restricted norm integral"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split the bridge into finite-norm a.e. finiteness and pointwise endpoint-equivalence application children"}, {"status": "needs-check", "date": "2026-07-15", "observation": "initial narrow check was blocked before elaboration because imported child object files were absent; made the atom self-contained"}, {"status": "proven", "date": "2026-07-15", "observation": "self-contained endpoint-null a.e. theorem passed the canonical narrow check"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-integrability-ae-finite-norm.md|A3-eReal-integrability-ae-finite-norm]]
- [[dependency-proofs/PT3/atoms/A3-eReal-integrability-endpoint-equivalence-application.md|A3-eReal-integrability-endpoint-equivalence-application]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 child: finite norm excludes the endpoint loci almost everywhere

## Statement

Let `u : ℂ → EReal` be measurable and suppose

```text
∫⁻ z, eRealNorm (u z) ∂μ < ∞.
```

Then, for `μ`-almost every `z`, both `u z ≠ ⊥` and `u z ≠ ⊤`. Equivalently,
the two endpoint level sets are `μ`-null.

## Recovered proof step

The integral finiteness theorem for a nonnegative measurable function gives
`eRealNorm (u z) ≠ ∞` almost everywhere. Apply the endpoint equivalence
`eRealNorm x ≠ ∞ ↔ x ≠ ⊥ ∧ x ≠ ⊤` pointwise. This is the exact step that
permits replacing extended-real addition by ordinary finite addition outside a
null set; it does not itself establish norm-integral finiteness.

## Smaller children

- the a.e. finite-value consequence of a finite `ENNReal` integral;
- conversion of the norm endpoint equivalence to the two level-set nullity
  statements.

## Dependencies

- `A3-eReal-norm-finite-iff`;
- finite-integral a.e. finiteness and measurable level-set APIs.

## Status history

- 2026-07-15: `source-needed-for-decomposition` — recovered the endpoint-null
  consequence of finite norm integral.

## Source correspondence

Repository `ERealFiniteAE.lean`; this is the source-to-project measure bridge.

## Status

`proven`: the Lean atom composes the verified finite-norm a.e. consequence with
the endpoint equivalence and obtains endpoint exclusion almost everywhere.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealIntegrabilityEndpointNull.lean`
