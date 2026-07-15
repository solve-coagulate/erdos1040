---
id: "A11-harmonic-measure-proof-tree"
package: "PT2"
kind: "structural"
status: "unclassified"
depends_on: []
history: [{"status": "unclassified", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A11 exterior harmonic measure: depth-first proof tree

## Target

For `H=filledHull(K)`, `Omega=ℂ \\ H`, and `a in Omega`, construct the
probability balayage of `delta_a` onto `frontier(H)` and transfer its support
to `K`.

## Tree

### 1. Verify the source domain

1. Use A6 to prove that `Omega` is the selected unbounded Green domain.
2. Match the source's boundary notation `partial D` with `frontier(H)`.
3. Match the source complement `D^c` with the whole filled hull, not merely
   the outer boundary or one complementary component.

Leaves/source obligation:

- exact Saff domain hypotheses and boundary/complement definitions;
- A6 exterior and frontier identities;
- positive-capacity/Greenian-domain assumptions.

### 2. Apply one-pole balayage existence

1. Instantiate the source theorem with the point mass `delta_a`.
2. Obtain a finite positive swept measure on the source boundary.
3. Prove mass preservation, so the swept measure is a probability.
4. Transfer support to `frontier(H) subset K` using A6.

Leaves/source obligations:

- existence of the harmonic measure/balayage;
- positivity and mass preservation;
- support theorem;
- point-mass admissibility.

### 3. Name the result

Define `omega_a` to be the resulting measure. Calling it harmonic measure is
terminology; it does not supply the existence theorem. Keep A11 separate from
the potential identity, which is A12.

## Honest status

`source-required`.

The first unresolved leaf is the unbounded-domain one-pole balayage theorem
with exact support and mass hypotheses. Local probability/support arithmetic
comes only afterwards.
