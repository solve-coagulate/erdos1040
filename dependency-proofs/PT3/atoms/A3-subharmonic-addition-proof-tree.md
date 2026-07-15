---
id: "A3-subharmonic-addition-proof-tree"
package: "PT3"
kind: "structural"
status: "unclassified"
depends_on: []
history: [{"status": "unclassified", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A3 subharmonic addition: proof tree

## Target

Let `u` and `v` be subharmonic on a connected open `Omega`, never `+infinity`,
and finite at a common point. Prove that `u+v` is subharmonic and not
identically `-infinity`.

## Tree

### 1. Define the extended-real sum

Use the repository's `EReal` addition and verify that the hypotheses exclude
the ambiguous `(+infinity)+(-infinity)` branch. In particular, if one summand
is `-infinity`, the other cannot be `+infinity`, so the sum is `-infinity`.

Leaves:

- endpoint arithmetic for the exact `EReal` implementation;
- measurability of the pointwise sum;
- preservation of the relevant no-`+infinity` property.

### 2. Prove the subharmonic axioms

1. Establish upper semicontinuity of the sum under the no-`+infinity`
   hypotheses, or invoke the exact extended-real addition lemma that supplies
   it.
2. Add the two circle-mean inequalities. Use monotonicity of the extended-real
   integral and the finite-value conditions to justify the addition of the
   circle means.
3. Verify the result for every closed disk/circle appearing in the selected
   definition of `SubharmonicOn`.

Leaves/source obligation:

- the source addition theorem for extended-real subharmonic functions;
- the corresponding upper-semicontinuity and circle-integral addition lemmas;
- exact agreement between the source's `-infinity` convention and the
  repository's normalized circle measure.

### 3. Prove nontriviality

At the common finite point `z0`, the sum is finite, so it is not identically
`-infinity`. When the common point is not supplied directly, obtain it by
applying A3 local integrability to both functions on a compact disk of
positive area and intersecting their full-measure finite loci.

Leaves:

- A3 local finite-a.e. consequence;
- positive-area disk inside `Omega`;
- intersection of two conull measurable sets;
- finite endpoint addition.

## Honest status

`source-required`.

The finite-point/nontriviality branch is local once A3 integrability is
closed. The subharmonicity branch remains the exact external addition theorem;
it must not be introduced as another project interface.
