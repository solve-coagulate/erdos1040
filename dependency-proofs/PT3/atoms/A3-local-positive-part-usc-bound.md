---
id: "A3-local-positive-part-usc-bound"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-local-positive-point-bound", "A3-local-positive-part-finite-subcover-maximum"]
source: "Ransford §§2.5–2.6; dependency-proofs/PT3/atoms/A3-local-positive-part-on-disk.md"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the compact upper-bound lemma as the first independent positive-part child"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "linked the pointwise finite upper-bound extraction needed at each compact point"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "added the finite-subcover maximum arithmetic child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-local-positive-point-bound.md|A3-local-positive-point-bound]]
- [[dependency-proofs/PT3/atoms/A3-local-positive-part-finite-subcover-maximum.md|A3-local-positive-part-finite-subcover-maximum]]

<!-- atom-query:graph-dependencies:end -->

















































# A3 child: compact upper bound from upper semicontinuity

## Statement

If `u : C → EReal` is upper semicontinuous on a compact set `C` and never
takes `+∞`, then there is a finite real `M` such that `u z ≤ (M : EReal)` for
every `z ∈ C`.

## Recovered proof step

For each `z ∈ C`, choose a real upper bound for `u z`. Upper semicontinuity
provides a neighborhood on which that bound is still valid. These
neighborhoods cover `C`; compactness gives a finite subcover, and the maximum
of the finitely many real bounds is a uniform `M`. The no-`+∞` hypothesis is
what makes each local bound finite.

## Smaller children

- the upper-semicontinuity neighborhood formulation for `EReal`;
- extraction of a finite real bound at each non-`+∞` value; see
  [the pointwise bound child](A3-local-positive-point-bound.md);
- finite-subcover maximum arithmetic.

## Dependencies

- `A3-local-positive-part-on-disk` as the parent application;
- compactness and upper semicontinuity for the exact `EReal` convention.

## Status history

- 2026-07-15: `source-needed-for-decomposition` — recovered the compact
  upper-semicontinuity bound.

## Source correspondence

Ransford §§2.5–2.6 local boundedness argument for subharmonic functions.

## Status

`source-needed-for-decomposition`: the exact `SubharmonicOn` upper-
semicontinuity field and its `EReal` neighborhood API remain to be matched.
