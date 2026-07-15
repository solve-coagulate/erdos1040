---
id: "A7-equilibrium-frostman-proof-tree"
package: "PT1"
kind: "structural"
status: "decomposed"
depends_on: []
history: [{"status": "unclassified", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "decomposed", "date": "2026-07-15", "observation": "created four source children separating measure existence, support, Frostman normalization, and the shared exceptional witness"}]
---
# A7 equilibrium/Frostman theorem: depth-first proof tree

## Target

For compact nonpolar `E subset ℂ`, construct a probability measure `omega_E`
supported on the outer boundary such that, in the project convention
`U(mu,z)=∫ log ||z-w|| dmu(w)`,

`U(omega_E,z)=log(capacity(E))` quasi-everywhere on `E`,

and

`U(omega_E,z)=log(capacity(E))+g_E(z)` on the unbounded exterior.

## Tree

### 1. Establish the capacity hypotheses

1. Prove or import that positive capacity is equivalent to nonpolarity under
   the selected source convention.
2. Apply A6 to replace `K` by its filled hull `H(K)` without changing
   capacity.
3. Identify the source's outer boundary with the project boundary and verify
   its inclusion in `K`.

Leaves:

- A6 geometry and capacity invariance;
- source/project capacity convention equivalence;
- outer-boundary support set semantics.

### 2. Construct the equilibrium measure

1. Use the exact energy minimization or equilibrium-measure existence theorem.
2. Prove the resulting measure is finite, positive, and has total mass one.
3. Transfer support from the source outer boundary to the project `H(K)` and
   then to `K` using A6.

Leaves/source obligations:

- [A7-equilibrium-measure-existence](A7-equilibrium-measure-existence.md);
- [A7-outer-boundary-support](A7-outer-boundary-support.md);
- compact/nonpolar hypotheses required by the source.

### 3. Translate the Frostman identity

1. Start with the source convention
   `U_source=∫ log(1/||z-w||) dmu(w)` and Robin constant `V_E`.
2. Negate the potential and use `capacity(E)=exp(-V_E)` to obtain the project
   constant `log(capacity(E))`.
3. Verify the q.e. identity on all of `E`, not merely on the original `K`.
4. Verify the exterior identity and define the Green correction with the same
   pole-at-infinity normalization used by A9.

Leaves/source obligations:

- [A7-frostman-sign-normalization](A7-frostman-sign-normalization.md);
- [A7-shared-exceptional-witness](A7-shared-exceptional-witness.md);
- exterior-domain identity and finiteness of the potential.

### 4. Specialize to capacity one

Only after the general theorem is closed, use A6 to infer
`capacity(H(K))=1`, hence `log(capacity(H(K)))=0`.

## Honest status

`source-required`.

The adapter's field assembly is not evidence of equilibrium existence or the
Frostman theorem. The first unresolved leaves are the source minimizer,
outer-boundary support, q.e. identity, and shared exceptional-set semantics.
