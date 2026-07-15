---
id: "A3-addition-subharmonicity-source"
package: "PT3"
kind: "source"
status: "source-required"
depends_on: ["A3-addition-usc-source", "A3-addition-mean-inequality-source", "A3-addition-singular-locus"]
source: "Ransford §§2.5–2.6 addition theorem; PT3SubharmonicCore.SubharmonicOn"
history: [{"status": "source-required", "date": "2026-07-15", "observation": "assembled the exact USC, finite-circle-mean, and no-top obligations for the source addition theorem"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-usc-source.md|A3-addition-usc-source]]
- [[dependency-proofs/PT3/atoms/A3-addition-mean-inequality-source.md|A3-addition-mean-inequality-source]]
- [[dependency-proofs/PT3/atoms/A3-addition-singular-locus.md|A3-addition-singular-locus]]

<!-- atom-query:graph-dependencies:end -->







































# A3 source child: subharmonicity of a finite sum

## Statement

For connected open `Ω`, if `u` and `v` satisfy the repository
`SubharmonicOn` axioms, never take `+∞`, and are finite at a common point, then
`fun z ↦ u z + v z` satisfies `SubharmonicOn` on `Ω`.

## Recovered proof step

The open-domain and no-`+∞` fields are inherited directly. The USC field is
the `A3-addition-usc-source` child. For each admissible closed disk, apply the
two individual circle-mean inequalities, use the finite-circle reassembly and
the ordered-real addition child, and invoke the singular-locus endpoint rule
to keep the EReal sum defined. The common finite point is used only for the
non-`-∞` conclusion and is not an additional local mean-value assumption.

## Smaller children

- `A3-addition-usc-source`;
- `A3-addition-mean-inequality-source`;
- inheritance of open-domain and no-top fields;
- the exact source-to-`SubharmonicOn` convention translation.

## Status and source obligation

`source-required`: the source theorem has now been decomposed into checkable
local obligations, but no cited source text or local proof has yet supplied
the planar extended-real addition theorem itself.
