---
id: "A3-eReal-integrability-endpoint-equivalence-application"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-eReal-integrability-ae-finite-norm", "A3-eReal-norm-finite-iff"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3ERealIntegrabilityEndpointEquivalence.lean"
source: "formalization/Formalization/EHP/Dependencies/PT3A3ENormFinite.lean and ERealFiniteAE.lean"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "separated pointwise endpoint-equivalence application from the a.e. finite-norm source step"}, {"status": "proven", "date": "2026-07-15", "observation": "lifted finite norm a.e. through the endpoint equivalence; narrow check succeeded"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-integrability-ae-finite-norm.md|A3-eReal-integrability-ae-finite-norm]]
- [[dependency-proofs/PT3/atoms/A3-eReal-norm-finite-iff.md|A3-eReal-norm-finite-iff]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 child: apply norm finiteness to obtain finite EReal values

## Statement

If `u` is `ERealLIntegrable` on `μ`, then for almost every `z`,
`u z ≠ ⊥ ∧ u z ≠ ⊤`.

## Recovered proof step

At each point in the a.e. set supplied by the finite-norm atom, rewrite the
premise with the proven equivalence
`eRealNorm x ≠ ∞ ↔ x ≠ ⊥ ∧ x ≠ ⊤`. The resulting conjunction is the finite
value set on which extended-real addition agrees with finite addition.

## Smaller children

- lift the pointwise equivalence through an almost-everywhere filter;
- split the conjunction into the bottom and top endpoint level-set nullity
  statements;
- combine the two null statements when a set-level formulation is required.

## Dependencies

- `A3-eReal-integrability-ae-finite-norm`;
- `A3-eReal-norm-finite-iff`.

## Source correspondence

This is the `filter_upwards [hlt]` block in `ERealFiniteAE.lean`, with the
endpoint equivalence supplied by `PT3A3ENormFinite.lean`.

## Status

`proven`: the pointwise endpoint-equivalence application is now a standalone
Lean atom. Endpoint-nullity packaging remains separate.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealIntegrabilityEndpointEquivalence.lean`
