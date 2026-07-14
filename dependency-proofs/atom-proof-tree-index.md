# A1–A15 proof-tree and leaf-closure index

## Purpose

This is the coverage check for the bottom-up workflow. Every assumption-register
item is classified as one of:

- `tree-required`: a composite or source-derived claim has a recursive human
  proof tree and unresolved leaves;
- `local-atom`: the claim is an elementary local consequence and does not
  need a larger tree;
- `assembly`: a local consequence whose prerequisites are listed in other
  trees;
- `historical`: retained for provenance or fallback only.

No row becomes Lean work merely because its tree exists. A Lean declaration is
allowed only after the row's local leaves are closed or its external theorem
has been independently verified and imported.

## Coverage matrix

| ID | Classification | Human proof/tree evidence | Current blocker or completion rule |
| --- | --- | --- | --- |
| A1 | `tree-required` | [ENT A1 tree](ENT/atoms/A1-separator-entire-function-proof-tree.md) | Verify NPS construction, compact-uniform convergence, translated strip bound, and real asymptotic remainder |
| A2 | `local-atom` | [A2 atom](ENT/atoms/A2-asymptotic-real-growth.md) and ENT adapter proof draft | Elementary ratio-to-positive-real-growth proof is local; it remains conditional on A1's source asymptotic |
| A3 | `tree-required` | [integrability tree](PT3/atoms/A3-local-integrability-proof-tree.md), [addition tree](PT3/atoms/A3-subharmonic-addition-proof-tree.md), and [singleton tree](PT3/atoms/A3-logarithmic-singleton-proof-tree.md) | Close negative-part local integrability, endpoint-safe subharmonic addition, and logarithmic-kernel subharmonicity |
| A4 | `assembly` | [A4 tree](PT3/atoms/A4-polar-area-nullness-proof-tree.md) | Close A3 and the finite extended-real integral-to-null-level-set lemma |
| A5 | `assembly` | [A5 tree](PT3/atoms/A5-finite-polar-union-proof-tree.md) | Close A3 finite-a.e. and addition leaves; keep finite union in shared PT3 |
| A6 | `tree-required` | [geometry tree](PT1/atoms/A6-filled-hull-geometry-proof-tree.md) and [capacity tree](PT1/atoms/A6-capacity-invariance-proof-tree.md) | Close planar complement-component/outer-boundary topology and general capacity invariance |
| A7 | `tree-required` | [A7 tree](PT1/atoms/A7-equilibrium-frostman-proof-tree.md) | Verify equilibrium existence, probability/support, q.e. Frostman identity, exterior identity, and shared witness semantics |
| A8 | `historical` | [continuation fallback](PT1/filled-hull-continuation.md) | Not on the active route; do not formalize unless the selected source formulation fails |
| A9 | `tree-required` | [A9 tree](PT1/atoms/A9-green-theory-proof-tree.md) | Verify Green existence, harmonicity/continuity, strict positivity, and capacity-normalized asymptotics |
| A10 | `assembly` | [source-finiteness tree](shared/atoms/A10-source-finiteness-proof-tree.md) and [local conversion atom](shared/atoms/A10-kernel-conversion.md) | Local conversion is closed under hypotheses; source componentwise finiteness must be proved on the same q.e. complement |
| A11 | `tree-required` | [A11 tree](PT2/atoms/A11-harmonic-measure-proof-tree.md) | Verify unbounded-domain balayage existence, mass preservation, point-mass admissibility, and support |
| A12 | `tree-required` | [A12 tree](PT2/atoms/A12-one-pole-balayage-proof-tree.md) | Verify exact source identity, whole-filled-hull q.e. domain, correction constant, and sign/Green normalization |
| A13 | `tree-required` | [A13 tree](PT2/atoms/A13-shared-exceptional-witness-proof-tree.md) | Obtain one exceptional set carrying identity, componentwise finiteness, polarity, and atomlessness |
| A14 | `tree-required` | [A14 tree](shared/atoms/A14-source-atomlessness-proof-tree.md) | Choose the finite-energy or polar-invisibility route per source measure, or retain genuine extended-real identities |
| A15 | `tree-required` | [A15 tree](shared/atoms/A15-polar-convention-proof-tree.md) | Prove both directions of source/project polarity equivalence, including outer capacity and q.e. conventions |

## Frozen integration boundary

The conditional theorem remains the regression artifact in
[`CapacityOneFourInterfaceDraft.lean`](../formalization/Formalization/EHP/CapacityOneFourInterfaceDraft.lean),
with its read-only audit in
[`CapacityOneAudit.lean`](../formalization/Formalization/EHP/CapacityOneAudit.lean).
This index does not authorize adding interfaces or widening its records.

## Verification rule

The matrix is complete only when each non-historical row has either:

1. a closed human proof with every leaf assigned to local mathematics/mathlib;
2. an exact verified external import with definitions, normalization, domain,
   exceptional-set, and axiom dependencies checked; or
3. an explicit blocker, as currently recorded above.

The current matrix satisfies (3), not (1) or (2), for the source-required
rows. Therefore the capacity-one theorem remains conditional.
