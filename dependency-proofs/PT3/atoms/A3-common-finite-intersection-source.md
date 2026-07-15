---
id: "A3-common-finite-intersection-source"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-common-finite-intersection-lean"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3CommonFiniteEIntegrable.lean"
source: "Repository ERealFiniteAE.lean and PT3 proof draft; elementary finite-measure lemma"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the positive-area conull-intersection lemma used by addition"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "linked the compiled restricted-measure conull-intersection packaging"}, {"status": "proven", "date": "2026-07-15", "observation": "derived a common finite point from two ERealLIntegrable witnesses on a positive-measure set"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-common-finite-intersection-lean.md|A3-common-finite-intersection-lean]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 child: two finite-a.e. witnesses have a common finite point

## Statement

Let `D` be a measurable set with positive finite planar measure. If

```text
∀ᵐ z ∂volume.restrict D, u z ≠ ⊥ ∧ u z ≠ ⊤
∀ᵐ z ∂volume.restrict D, v z ≠ ⊥ ∧ v z ≠ ⊤,
```

then there exists `z ∈ D` where both `u z` and `v z` are finite. The Lean
atom proves this directly from the repository's `ERealLIntegrable` predicate.

## Recovered proof step

Intersect the two conull sets. Its complement is null by subadditivity, so it
cannot contain all of the positive-measure set `D`. A point in the intersection
also lies in `D` after using the restricted-measure support statement. This is
the exact measure-theoretic bridge from local EReal integrability to the
common-finite-point hypothesis of the addition theorem.

## Smaller children

- intersection of two almost-everywhere properties;
- positivity of a nondegenerate closed disk;
- a positive-measure set is not contained in a null set;
- extracting membership from `volume.restrict D`.

## Lean bridge

The measure-theoretic conjunction is packaged in
`A3-common-finite-intersection-lean`; the remaining source work is only the
application to the disk and the two finite-a.e. predicates.

## Source correspondence

Repository `ERealFiniteAE.lean` and the PT3 proof draft; this is an elementary
measure-theoretic consequence rather than a claim that Ransford supplies the
Lean packaging.

## Status

`proven` for the measure-theoretic application. The source obligation for A3
remains the construction of `ERealLIntegrable` from subharmonicity.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3CommonFiniteEIntegrable.lean`
