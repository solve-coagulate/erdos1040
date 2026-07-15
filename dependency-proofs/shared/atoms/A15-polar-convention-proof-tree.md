---
id: "A15-polar-convention-proof-tree"
package: "shared"
kind: "structural"
status: "unclassified"
depends_on: []
history: [{"status": "unclassified", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A15 polarity-convention bridge: depth-first proof tree

## Target

For every PT1/PT2 exceptional set `S`, prove equivalence between the source
polar/q.e. notion and the shared PT3 `isPolar(S)` predicate.

## Tree

### 1. PT3-polar implies source-polar

1. Unpack a nontrivial extended-real subharmonic witness.
2. Apply the theorem that its `-infinity` locus has outer capacity zero.
3. Transfer containment to the source exceptional-set convention.

Leaves/source obligations:

- subharmonic `-infinity`-locus capacity theorem;
- outer-capacity definition and monotonicity;
- source q.e. convention.

### 2. Source-polar implies PT3-polar

1. Start with source outer capacity zero.
2. Use the capacity-zero construction of a subharmonic potential whose
   `-infinity` locus contains `S`.
3. Prove the witness is not identically `-infinity`, including any countable
   sum or exhaustion used in the construction.

Leaves/source obligations:

- capacity-zero-to-subharmonic-potential theorem;
- nontriviality of the constructed witness;
- compact versus outer capacity comparison.

### 3. Preserve the witness

Translate the one source exceptional set once and reuse it for A12 identity,
A10 finiteness, and A14 atomlessness. Do not establish equivalence only for
the set's name while changing its meaning in each package.

## Honest status

`source-required`.

Both directions are classical potential-theory leaves; matching field names
or compiling an adapter does not prove the convention equivalence.
