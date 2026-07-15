---
id: "A3-eReal-integrability-packaging-part-integrals-measurable"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-eReal-norm-positive-negative-bound"]
source: "Mathlib EReal measurable positive/negative-part API; repository ERealFiniteAE.lean"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated measurability of the two nonnegative part integrands before lower-integral addition"}]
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

`source-needed-for-decomposition`: the branch names and endpoint convention
must be fixed before attaching a Lean theorem without changing the packaging
interface.

## Source correspondence

Mathlib EReal positive/negative-part measurability API; repository
`ERealFiniteAE.lean` packaging.
