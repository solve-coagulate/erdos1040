---
id: "A3-eReal-integrability-ae-finite-norm"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-eReal-norm-measurable"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3ERealIntegrabilityAEFiniteNorm.lean"
source: "formalization/Formalization/EHP/Dependencies/ERealFiniteAE.lean"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the finite ENNReal integral to a.e. finite norm step as a standalone source child"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "linked the standalone measurability prerequisite for the norm integrand"}, {"status": "proven", "date": "2026-07-15", "observation": "packaged the exact ae_lt_top consequence as a standalone PT3 atom; narrow check succeeded"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-norm-measurable.md|A3-eReal-norm-measurable]]

<!-- atom-query:graph-dependencies:end -->

















































# A3 child: finite norm integral implies a.e. finite norm

## Statement

If `u : α → EReal` is `ERealLIntegrable` on `μ`, then
`eRealNorm (u x) < ∞` for `μ`-almost every `x`.

## Recovered proof step

Apply `ae_lt_top` to the measurable integrand `eRealNorm ∘ u` and its finite
integral. The standalone Lean theorem is exactly this generic consequence;
the endpoint equivalence is recorded separately.

## Smaller children

- identify the norm integrand `g z = eRealNorm (u z)`; see
  [the measurable norm child](A3-eReal-norm-measurable.md);
- supply measurability of `g`;
- supply `(∫⁻ z, g z ∂μ) ≠ ∞`.

## Dependencies

- `ERealLIntegrable.measurable` and `ERealLIntegrable.finite`;
- the measurable nonnegative-integral a.e.-finiteness theorem.

## Source correspondence

This is the `have hlt : ∀ᵐ x ∂μ, eRealNorm (u x) < ∞ :=
ae_lt_top hu.measurable hu.finite` step in `ERealFiniteAE.lean`.

## Status

`proven`: the repository theorem has been packaged as a standalone PT3 Lean
atom. This does not yet establish endpoint-nullity or subharmonicity.

## Lean verification

Lean verification:

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealIntegrabilityAEFiniteNorm.lean`
