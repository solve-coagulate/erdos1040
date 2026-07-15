---
id: "A5-finite-polar-union-proof-tree"
package: "PT3"
kind: "structural"
status: "unclassified"
depends_on: []
history: [{"status": "unclassified", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "unclassified", "date": "2026-07-15", "observation": "linked binary and finite-family child atoms recovered for A5"}]
---
# A5 finite polar unions: depth-first proof tree

## Target

The finite union of polar subsets of `ℂ` is polar under the shared PT3
predicate.

## Tree

### 1. Binary union

Durable child: [A5-binary-polar-union](A5-binary-polar-union.md).

Let `S` and `T` have witnesses `u` and `v`. Find a point `z0` at which both
witnesses are finite. On a disk of positive area, A3 local integrability
gives each witness a full-measure finite locus; their intersection is
nonempty.

Leaves:

- positive-area closed disk in `ℂ`;
- A3 finite-a.e. consequence;
- intersection of two full-measure subsets of a positive-measure set;
- finite `EReal` endpoint addition at `z0`.

### 2. Add the witnesses

Apply the A3 addition tree to `u+v`. If `z in S`, then `u(z)=-infinity` and
`v(z) != +infinity`, so `(u+v)(z)=-infinity`; the same argument applies to
`T`. Hence `S ∪ T` lies in the new witness's singular locus.

Leaves:

- no-`+infinity` property of both summands;
- endpoint arithmetic `-infinity + x = -infinity` for `x != +infinity`;
- witness nontriviality from the common finite point.

### 3. Finite induction

Durable child: [A5-finite-family-induction](A5-finite-family-induction.md).
The empty-family leaf is isolated in [A5-empty-polar-base](A5-empty-polar-base.md).

Use the binary result with the empty-set base case and induct over a finite
index set. Do not generalize this claim to countable unions: that is not
needed by the current proof and would be a different theorem.

Leaves:

- empty set has a valid polar witness under the exact definition;
- finite-set induction and union associativity;
- preservation of the witness hypotheses at each induction step.

## Honest status

`assembly` conditional on A3 local integrability and addition. It is not a
separate external interface.
