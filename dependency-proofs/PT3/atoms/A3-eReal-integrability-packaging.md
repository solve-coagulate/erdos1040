---
id: "A3-eReal-integrability-packaging"
package: "PT3"
kind: "source"
status: "source-required"
depends_on: ["A3-eReal-norm-positive-negative-bound", "A3-eReal-integrability-endpoint-null", "A3-eReal-integrability-packaging-part-integrals"]
source: "Repository formalization ERealFiniteAE.lean and dependency-proofs/PT3/proof-draft.md (source theorem translation pending)"
history: [{"status": "source-required", "date": "2026-07-15", "observation": "decomposed the final packaging step for local extended-real integrability"}, {"status": "source-required", "date": "2026-07-15", "observation": "isolated the endpoint-safe pointwise norm bound as a smaller child"}, {"status": "source-required", "date": "2026-07-15", "observation": "linked the finite-norm endpoint-nullity child needed for a.e. finite-part reassembly"}, {"status": "source-required", "date": "2026-07-15", "observation": "separated finite positive/negative lintegral addition from endpoint-safe reassembly"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-norm-positive-negative-bound.md|A3-eReal-norm-positive-negative-bound]]
- [[dependency-proofs/PT3/atoms/A3-eReal-integrability-endpoint-null.md|A3-eReal-integrability-endpoint-null]]
- [[dependency-proofs/PT3/atoms/A3-eReal-integrability-packaging-part-integrals.md|A3-eReal-integrability-packaging-part-integrals]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 child: package the two extended-real parts

## Statement

For a measurable `u : ℂ → EReal` on a compact set `C`, finite integrals of the
positive and negative extended-real parts imply
`ERealLIntegrable u (volume.restrict C)` for the repository’s `eRealNorm`.

## Recovered proof step

The norm used by the repository is infinite exactly at either endpoint and is
otherwise `ENNReal.ofReal |u.toReal|`. Away from the endpoint null sets, the
absolute-value integrand is bounded by the sum of the positive and negative
parts. Thus finiteness of those two nonnegative integrals gives finiteness of
the norm integral by monotonicity and addition. Measurability follows by
composition of the measurable `u` with the endpoint-aware norm map. The
result is precisely the two-field witness required by `ERealLIntegrable`.

The already-compiled generic consequence
`finite_ae_of_eRealLIntegrable` may be used only after this packaging step;
it does not prove the packaging itself.

## Dependencies

- the definition of `ERealLIntegrable` and `eRealNorm` in `ERealFiniteAE`;
- measurable positive/negative-part maps on `EReal`;
- finite-addition and monotonicity lemmas for `ENNReal` integrals;
- `A3-eReal-integrability-endpoint-null` for the endpoint-null exceptional set;
- `A3-local-eReal-integrability` for the parent theorem’s local hypotheses.

## Source correspondence

Repository `ERealFiniteAE.lean` and `PT3/proof-draft.md`; the source-to-project
translation is not yet formalized.

## Status

`source-required`: the exact endpoint-part identities have not yet been
formalized for the project’s `eRealNorm`. No Lean verification is claimed;
this is a durable decomposition of the final source-to-predicate step.
