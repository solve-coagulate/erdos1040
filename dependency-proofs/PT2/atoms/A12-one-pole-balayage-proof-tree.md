---
id: "A12-one-pole-balayage-proof-tree"
package: "PT2"
kind: "structural"
status: "unclassified"
depends_on: []
history: [{"status": "unclassified", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A12 one-pole balayage identity: depth-first proof tree

## Target

For `a in Omega=ℂ \\ filledHull(K)`, prove q.e. on the whole filled hull:

`U_project^(omega_a)(z) = log ||z-a|| - g_Omega(a)`.

## Tree

### 1. Start with the source identity

1. State the source potential convention `log(1/||z-w||)`.
2. State the source q.e. identity for the balayage of `delta_a` on `D^c`.
3. Verify whether the source correction is `+g(a,infinity)` or a differently
   normalized constant.

First source leaf:

- [`A12-saff-balayage-source-theorem`](A12-saff-balayage-source-theorem.md),
  the exact Saff (3.14)–(3.16) theorem, including domain, q.e. set, and
  correction constant.

### 2. Translate the domain

1. Use A6 to identify `D` with the unbounded component of `ℂ \\ H`.
2. Prove `D^c=H`, so the identity applies to every point of the filled hull
   outside one polar exceptional set.
3. Do not invoke a componentwise continuation theorem unless the selected
   source actually requires it.

Leaves:

- A6 exterior-complement identity;
- source/project q.e. convention (A15);
- named exceptional-set retention (A13).

### 3. Translate signs and Green normalization

1. Substitute `U_source^(delta_a)=log(1/||z-a||)`.
2. Negate the source identity to obtain the project logarithm.
3. Identify the source Green correction with A9's `g_Omega(a)`.
4. Keep the correction constant until any capacity-one normalization is
   explicitly justified.

Leaves:

- sign arithmetic for the two potential conventions;
- A9 Green normalization;
- A15 source/project polarity equivalence.

### 4. Package the named witness

Return the identity with one polar exceptional set. `A13` separately packages
the common-witness finiteness and atomlessness data needed for the later real
potential conversion; that bookkeeping is downstream of this identity leaf.

## Honest status

`source-required`.

The theorem's existence and exact q.e. domain are the blockers; sign
arithmetic is local only after those source semantics are closed.
