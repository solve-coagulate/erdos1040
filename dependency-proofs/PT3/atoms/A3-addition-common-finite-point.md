---
id: "A3-addition-common-finite-point"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-common-finite-intersection-source"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3CommonFiniteSum.lean"
source: "Repository ERealFiniteAE.lean; elementary EReal endpoint arithmetic"
history: [{"status": "source-required", "date": "2026-07-15", "observation": "recovered the positive-area disk argument for a common finite point"}, {"status": "source-required", "date": "2026-07-15", "observation": "linked the exact restricted-volume conull-intersection child"}, {"status": "proven", "date": "2026-07-15", "observation": "packaged the non-bottom sum at a common finite point from two ERealLIntegrable witnesses"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-common-finite-intersection-source.md|A3-common-finite-intersection-source]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 child: common finite point gives a non-bottom sum

## Statement

On a positive-measure set, two `ERealLIntegrable` functions have a common
finite point, and their extended-real sum is not bottom at that point.

## Proof

Apply the finite-a.e. consequence of `ERealLIntegrable` to both restricted
measures and extract a point from their conull intersection. The finite
endpoint addition simplification then gives that the sum is neither endpoint,
in particular not `⊥`.

## Status

`proven` as the measure-theoretic nontriviality child. Subharmonic addition
itself remains source-required.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3CommonFiniteSum.lean`
