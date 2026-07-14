# PT2: exterior balayage

## Target

Construct the PT2 value whose probability, support, balayage-potential, and
integrability fields have the compact capacity-one and exterior-pole
hypotheses used by the proof. In the final refactored boundary, finite-polar-
union closure is supplied by the selected PT3 package rather than duplicated
inside PT2; the legacy record still carries that field locally.

## Proof work packages

1. Fix the filled-hull/exterior-domain and boundary-measure conventions.
2. Construct exterior harmonic measure and prove probability and support.
3. Prove the one-pole identity
   `U^(ω_a)(z) = log |z-a| - g_K(a)` quasi-everywhere.
4. Prove the matching kernel integrability statement on the same exceptional
   set.
5. Prove the finite union closure needed by the finite-circle superposition.

The complete source-dependent derivation is in [`proof-draft.md`](proof-draft.md),
and the indexed constructor target is in
[`adapter-contract.md`](adapter-contract.md). The exact source-domain check for
the active route is recorded in [`saff-balayage-audit.md`](saff-balayage-audit.md).
The active source route uses Saff’s unbounded-domain balayage formulas
(3.14)--(3.16), whose q.e. domain is the complement of the exterior component,
namely the whole filled hull. The shared continuation lemma in
[`../PT1/filled-hull-continuation.md`](../PT1/filled-hull-continuation.md) is
retained only as a fallback for weaker source formulations.
PT2 must also be tied to the selected PT1 geometry before its source adapter
is written; otherwise `harmonicMeasure` is incorrectly independent of the
filled hull and Green function used in its own fields. The shared migration is
in [`../boundary-refactor.md`](../boundary-refactor.md).

The Lean staging now separates the source obligations into
`PT2HarmonicMeasure.lean.draft` (probability and outer-boundary support) and
`PT2Balayage.lean.draft` (the named one-pole q.e. potential witness). The
`PT2Adapter.lean.draft` constructor consumes both packages explicitly.
The harmonic-measure source is indexed by the selected PT1 value; the kernel
appears only as an inherited implicit index and is not an independent
harmonic-measure assumption.
The Lean-shaped construction order and named-witness boundary are recorded in
[`implementation-proof-draft.md`](implementation-proof-draft.md).

The bottom-up human atoms are now separated under [`atoms/`](atoms/): A11
exterior harmonic measure, A12 one-pole balayage, and A13 the shared
exceptional-set/finiteness witness. These records are the mathematical work
queue; the staged PT2 modules remain conditional audit artifacts until their
source leaves are proved or formally imported.

Saff’s equations (3.14)--(3.16) are the active source for the unbounded-domain
one-pole identity and the mass/support facts. Saff--Totik, Theorem II.4.4,
and Pritsker, equation (5.11), remain normalization and notation
cross-checks. Exact hypotheses, the shared exceptional-set integrability
conversion, and the source/project polarity match remain open.

No PT2 mathematical implementation is currently claimed; the source
decomposition and adapter wiring have been directly checked.

A11–A13 are recursively decomposed in
[`atoms/A11-harmonic-measure-proof-tree.md`](atoms/A11-harmonic-measure-proof-tree.md),
[`atoms/A12-one-pole-balayage-proof-tree.md`](atoms/A12-one-pole-balayage-proof-tree.md),
and [`atoms/A13-shared-exceptional-witness-proof-tree.md`](atoms/A13-shared-exceptional-witness-proof-tree.md).
The trees keep domain identification, mass/support, sign conversion, genuine
potential finiteness, and one-set exceptional semantics separate.
