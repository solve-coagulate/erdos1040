---
id: "A3-eReal-integrability-packaging-part-integrals-measurable"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-eReal-norm-positive-negative-bound"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3ERealBranchCompositionMeasurable.lean"
source: "Mathlib EReal measurable positive/negative-part API; repository ERealFiniteAE.lean"
history: [
  {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated measurability of the two nonnegative part integrands before lower-integral addition"},
  {"status": "proven", "date": "2026-07-15", "observation": "reused the checked branch-composition lemma in `Formalization.EHP.Dependencies.PT3A3ERealBranchCompositionMeasurable`; narrow check `./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealBranchCompositionMeasurable.lean` exited 0"}
]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-norm-positive-negative-bound.md|A3-eReal-norm-positive-negative-bound]]

<!-- atom-query:graph-dependencies:end -->
























# A3 source child: measurable positive and negative parts

## Statement

For measurable `u : α → EReal`, the nonnegative functions used by the
repository's EReal integrability packaging—its positive and negative parts,
or the corresponding `eRealNorm`-derived branches—are measurable.

## Recovered proof

Apply measurability of the EReal order maps and composition with the measurable
function `u`. The branch definitions are Borel functions of one EReal value;
their exceptional endpoint values are assigned by the repository convention,
so no pointwise finiteness assumption is needed for measurability. This child
supplies the hypotheses for lower-integral additivity; it does not prove that
either integral is finite.

## Smaller children

- identify the exact positive/negative branch definitions in `ERealFiniteAE`;
- match their Borel measurability lemmas to the pinned Mathlib API;
- compose those lemmas with `Measurable u`.

## Status and Lean boundary

`proven`: the measurable branch pair is already packaged by the checked local
Lean lemma `PT3A3ERealBranchCompositionMeasurable.measurable_positive_negative_branches`.

## Source correspondence

Mathlib EReal positive/negative-part measurability API; repository
`ERealFiniteAE.lean` packaging.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ERealBranchCompositionMeasurable.lean`
