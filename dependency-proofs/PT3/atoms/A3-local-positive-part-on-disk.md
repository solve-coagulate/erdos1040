---
id: "A3-local-positive-part-on-disk"
package: "PT3"
kind: "source"
status: "source-required"
depends_on: ["A3-local-positive-part-usc-bound"]
source: "Ransford §§2.5–2.6; repository dependency-proofs/PT3/proof-draft.md (exact theorem number pending)"
history: [{"status": "source-required", "date": "2026-07-15", "observation": "decomposed from the local-integrability proof tree: positive-part control on a compact disk"}, {"status": "source-required", "date": "2026-07-15", "observation": "recovered the compact upper-bound argument and separated EReal positive-part, measurability, and finite-volume children"}, {"status": "source-required", "date": "2026-07-15", "observation": "linked the compact upper-semicontinuity bound as an explicit child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-local-positive-part-usc-bound.md|A3-local-positive-part-usc-bound]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 child: positive-part control on a compact disk

## Statement

Let `u : ℂ → EReal` be `SubharmonicOn u Ω`, let `D` be a compact disk with
`D ⊆ Ω`, and assume `u` never equals `+∞` on `Ω`. Then the positive part of
`u` is bounded on `D` and has finite Lebesgue integral there.

## Recovered proof step

Because `D` is compact and `u` is upper semicontinuous on `D`, the finite
sublevel sets `{z ∈ D | u z ≥ t}` cannot remain nonempty for every real `t`;
otherwise compactness and the finite-intersection property would produce a
point with value `+∞`. Hence there is a real `M` with `u z ≤ M` on `D`.
Pointwise, `u⁺ z ≤ max M 0`. The positive-part map is measurable, and the
constant bound is integrable on `volume.restrict D` because a compact disk has
finite planar volume. Monotonicity then gives finite integral of `u⁺`.

This handles only the positive part. It does not establish local integrability
of the negative part, which is the classical subharmonic input still needed by
the parent atom.

## Dependencies

- the exact `UpperSemicontinuousOn` clause of `PT3SubharmonicCore`;
- compactness of a closed disk and finiteness of its Lebesgue measure;
- measurability of the positive-part map for `EReal`;
- the parent atom `A3-local-eReal-integrability`.
- compact upper-boundedness for a finite-valued upper-semicontinuous
  `EReal` function;
- `A3-local-positive-part-usc-bound` for the compact upper bound;
- the pointwise positive-part bound and its measurable realization;
- finite volume of a closed disk and bounded-function integrability.

## Source correspondence

Ransford §§2.5–2.6 and the repository `PT3/proof-draft.md`; exact theorem
number remains pending.

## Status

`source-required`: the repository has not fixed the positive-part API for its
extended-real norm, and the classical negative-part theorem remains separate.
No Lean verification is claimed; this is a source decomposition artifact.
