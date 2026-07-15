---
id: "A9-green-theory-proof-tree"
package: "PT1"
kind: "structural"
status: "unclassified"
depends_on: []
history: [{"status": "unclassified", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A9 exterior Green theory: depth-first proof tree

## Target

For the unbounded component `Omega=ℂ \ H(K)` of a compact positive-capacity
filled hull, construct the Green function at infinity `g_Omega` with

`g_Omega > 0` on `Omega`,

continuity on `Omega`, and

`g_Omega(z)-log ||z|| -> 0` as `z -> infinity` when `capacity(H(K))=1`.

## Tree

### 1. Identify the Green domain

1. Use A6-filled-hull-geometry to prove `Omega` is the selected unbounded domain.
2. Verify openness, connectedness, and unboundedness.
3. Verify the nonpolar/positive-capacity hypothesis needed for a Green
   function with pole at infinity.

Leaves:

- A6-filled-hull-geometry;
- source definition of a Greenian unbounded domain;
- capacity/nonpolarity convention.

### 2. Construct and regularize the Green function

Choose and document one route:

- define `g` from the equilibrium potential and Robin constant, or
- invoke the source Green-function existence theorem directly.

Then prove:

1. `g` is harmonic on `Omega`;
2. `g` is continuous on `Omega`;
3. `g >= 0` and is strictly positive in the domain.

Leaves/source obligations:

- A7-equilibrium-frostman or the direct Green existence theorem;
- harmonicity/continuity theorem;
- strong maximum principle or the source strict-positivity theorem;
- compatibility with irregular boundary points, where only q.e. boundary
  behavior may be available.

### 3. Prove the normalization at infinity

1. Relate the asymptotic constant in `g(z)-log ||z||` to the Robin constant.
2. Translate `V_E=-log(capacity(E))` into the project convention.
3. Specialize `capacity(H(K))=1` and obtain zero asymptotic constant.

Leaves/source obligations:

- exact pole-at-infinity asymptotic theorem;
- capacity/Robin sign conversion;
- no hidden change from `H(K)` to its outer boundary.

### 4. Package A9

Return the Green function, domain, positivity, continuity, and normalization
as one completed human atom only when all preceding leaves are closed. A9 is
used by the exterior-buffer and Green-level proof trees, but those consumers
must not supply missing Green facts as assumptions.

## Honest status

`source-required`.

The exact external blocker is Green existence/regularity plus its
capacity-normalized asymptotic on the A6-selected domain. A named function in
Lean without these theorems is not evidence.
