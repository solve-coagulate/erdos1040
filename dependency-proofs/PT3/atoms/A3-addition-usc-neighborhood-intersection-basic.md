---
id: "A3-addition-usc-neighborhood-intersection-basic"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-addition-usc-finite-thresholds"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3AdditionUSCNeighborhoodIntersectionBasic.lean"
source: "Mathlib topology neighborhood intersection; PT3SubharmonicCore upper-semicontinuity convention"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the purely topological intersection before the EReal addition bound"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the exact filter step: `inter_mem` combines the two neighborhood memberships, after which estimates are combined by `Set.mem_inter_iff`"}, {"status": "needs-check", "date": "2026-07-15", "observation": "translated the generic neighborhood-intersection child into a standalone Lean atom; narrow verification pending"}, {"status": "proven", "date": "2026-07-15", "observation": "canonical narrow check passed with ./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3AdditionUSCNeighborhoodIntersectionBasic.lean"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-usc-finite-thresholds.md|A3-addition-usc-finite-thresholds]]

<!-- atom-query:graph-dependencies:end -->
























# A3 source child: intersection of two USC neighborhoods

## Statement

If `U ∈ 𝓝 z` and `V ∈ 𝓝 z`, then `U ∩ V ∈ 𝓝 z`. In a neighborhood-based
upper-semicontinuity proof, any pointwise estimate valid on `U` and another
valid on `V` may therefore be combined on one neighborhood of `z`.

## Recovered proof

Use the neighborhood-filter theorem `Filter.inter_mem` (also exposed as
`inter_mem` in the local filter namespace): from `U ∈ 𝓝 z` and `V ∈ 𝓝 z`
obtain `U ∩ V ∈ 𝓝 z`. Pointwise, membership is unpacked with
`Set.mem_inter_iff`; no EReal arithmetic is used in this child. The later
child applies the finite-threshold addition inequality to points of `U ∩ V`.

## Smaller children

- translate the selected `SubharmonicOn` USC field into membership in `𝓝 z`;
- apply the finite EReal threshold inequality pointwise on `U ∩ V`.

## Status and Lean boundary

The convention-dependent USC translation remains source-level, but the generic
topological child is now isolated in
`PT3A3AdditionUSCNeighborhoodIntersectionBasic.lean`. It proves both filter
intersection and pointwise membership without choosing the PT3 adapter's USC
field.

Verification (canonical narrow check):

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3AdditionUSCNeighborhoodIntersectionBasic.lean`

## Source correspondence

Mathlib topology neighborhood intersection; the PT3 upper-semicontinuity
convention recovered from the source addition argument.
