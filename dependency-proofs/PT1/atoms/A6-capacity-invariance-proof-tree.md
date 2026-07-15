---
id: "A6-capacity-invariance-proof-tree"
package: "PT1"
kind: "structural"
status: "unclassified"
depends_on: []
history: [{"status": "unclassified", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A6 capacity invariance under filling: depth-first proof tree

## Target

For compact `K subset ℂ` and filled hull `H(K)`, prove
`capacity(H(K)) = capacity(K)` without assuming capacity one.

## Tree

### 1. Match the exterior domains

1. Use the A6 geometry tree to show the unbounded component of `ℂ \\ K` is
   the unbounded component used to define `H(K)`.
2. Show that filling bounded complementary components does not change this
   unbounded domain.

Leaf/source obligation:

- exact outer-boundary/unbounded-domain equality theorem under the project
  definition of filled hull.

### 2. Transfer the capacity invariant

Choose one route and document it completely.

Route A, Green normalization:

1. Define the Green function at infinity for the common unbounded domain.
2. Prove uniqueness of the Green function with the selected pole and boundary
   normalization.
3. Compare the constant term in `g(z)-log|z|` for `K` and `H(K)`.
4. Convert equality of Robin constants to equality of capacities.

Route B, outer boundary:

1. Prove capacity is unchanged when passing from a compact set to its outer
   boundary.
2. Prove `K` and `H(K)` have the same outer boundary.
3. Apply the two equalities to obtain capacity invariance.

Leaves/source obligations:

- exact capacity/Robin-constant definition and sign convention;
- Green uniqueness or the outer-boundary capacity theorem;
- outer-boundary equality, if Route B is selected;
- positivity/nonpolar hypotheses required by the source theorem.

### 3. Specialize only afterwards

From the general equality, derive `capacity(K)=1 -> capacity(H(K))=1`.
Capacity one must not be used to prove the general invariance statement.

## Honest status

`source-required`.

The local equality chain in the Lean staging file is only an assembly of
explicit assumptions. The missing capacity/Green or outer-boundary theorem
is the actual blocker and must be closed before formalization-ready status.
