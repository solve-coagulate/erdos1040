# PT1: capacity, equilibrium, and Green theory

## Target

Construct a `CapacityGreen.PT1 isPolar` value with the exact compact,
capacity-one hypotheses in the boundary module.

## Proof work packages

1. Fix the definition and normalization of logarithmic capacity.
2. Construct the filled hull and prove compactness, inclusion, frontier, and
   capacity invariance for compact inputs.
3. Construct the equilibrium measure for `H=filledHull K` on compact
   positive-capacity inputs, then specialize the source `log(capacity)`
   identities at capacity one and prove probability and support transfer to
   `K`.
4. Prove the zero quasi-everywhere potential identities on the compact and
   filled hull.
5. Prove the exterior Green identity, positivity, continuity, and the stated
   kernel integrability on the selected exceptional-set complement.

The complete source-dependent derivation is in [`proof-draft.md`](proof-draft.md),
and the field-by-field constructor target is in
[`adapter-contract.md`](adapter-contract.md).
The older componentwise whole-hull continuation route is isolated in
[`filled-hull-continuation.md`](filled-hull-continuation.md) as a fallback.
The active PT1 route applies Frostman directly to `filledHull K`, so it does
not take continuation as an additional assumption.
The elementary hull-geometry derivation is isolated in
[`geometry-proof-draft.md`](geometry-proof-draft.md).
Its Lean staging package `PT1Geometry.lean.draft` now proves compactness and
`K ⊆ filledHull K` from the exterior-complement geometry, and the PT1 adapter
uses that package as a nested source component. Its remaining topological
source obligation is interior containment of filled-hull points outside `K`;
capacity invariance is now locally derived from two explicit outer-boundary
source facts, which remain classical source obligations. The
equilibrium and Green fields are now isolated in the separately checked
`PT1Equilibrium.lean.draft` source contract, indexed by the geometry and
capacity maps.
The capacity-invariance obligation is isolated in
[`capacity-invariance.md`](capacity-invariance.md), with the corresponding
Lean source contract in `PT1Capacity.lean`.
The exact source/sign/domain comparison is isolated in
[`saff-equilibrium-audit.md`](saff-equilibrium-audit.md).
The exact source-to-Lean handoff and acceptance criteria are in
[`source-import-packet.md`](source-import-packet.md).
The Lean-shaped construction order and source boundary are recorded in
[`implementation-proof-draft.md`](implementation-proof-draft.md).
The bottom-up human atoms are now separated under [`atoms/`](atoms/): A6
filled-hull geometry, A6 capacity invariance, A7 equilibrium/Frostman, and A9
Green theory. These are the mathematical work queue. The existing Lean
geometry and adapter drafts remain conditional audit artifacts until the
source leaves of these atoms are proved or formally imported.

A6 is recursively decomposed in
[`atoms/A6-filled-hull-geometry-proof-tree.md`](atoms/A6-filled-hull-geometry-proof-tree.md)
and [`atoms/A6-capacity-invariance-proof-tree.md`](atoms/A6-capacity-invariance-proof-tree.md).
The first unresolved leaves are the planar complement-component theorem and
the capacity/outer-boundary or Green-normalization theorem.

A7 and A9 are likewise decomposed in
[`atoms/A7-equilibrium-frostman-proof-tree.md`](atoms/A7-equilibrium-frostman-proof-tree.md)
and [`atoms/A9-green-theory-proof-tree.md`](atoms/A9-green-theory-proof-tree.md).
Their source obligations include equilibrium-measure existence, support,
q.e. identities, Green regularity, and the shared potential conventions.
Before an implementation is attempted, read the shared boundary migration in
[`../boundary-refactor.md`](../boundary-refactor.md): the source q.e. identity
and extended-potential finiteness must share one named exceptional set, which
now also carries atomlessness for the real-kernel conversion; the later
conversion must respect the extended-real logarithmic kernel.

The source comparison uses Saff, Definition 1.8, Theorem 1.9 and its
outer-boundary discussion, Theorem 1.12, and Definition 3.4/equation (3.1),
together with the normalization audit in
`index/lean-interface-correspondence.md`.

No equilibrium/Green PT1 implementation is currently claimed; the local
geometry projection, outer-boundary support transfer, and adapter wiring have
been directly checked.
