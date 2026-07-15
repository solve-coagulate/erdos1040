---
id: "A13-shared-exceptional-witness-proof-tree"
package: "PT2"
kind: "structural"
status: "unclassified"
depends_on: []
history: [{"status": "unclassified", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A13 shared exceptional witness: depth-first proof tree

## Target

For each pole `a`, produce one set `N_a` that simultaneously carries the
polar exception, A12 identity, componentwise kernel finiteness, and the
null-singularity condition needed for A10 conversion.

## Tree

### 1. Start from the source q.e. set

1. Obtain the exceptional set from the genuine A12 source identity.
2. Translate it to the shared PT3 polarity using A15.
3. Do not independently discard null sets from later measurability or
   integrability arguments.

Leaves:

- source q.e. set exists and is polar;
- A15 source/project equivalence;
- set-complement and finite-intersection bookkeeping.

### 2. Establish genuine potential finiteness

On `H \ N_a`, prove both positive and negative canonical logarithmic kernel
integrals are finite, or retain the source's genuine extended-real identity
instead of claiming a real Bochner conversion.

Leaves:

- source componentwise finiteness theorem (A10);
- measurability of the singular logarithmic kernel;
- no `infinity - infinity` totalization;
- exact domain on which the source identity is finite.

### 3. Establish null mass at singularities

For every point where A10 conversion is used, prove the source measure gives
that singleton zero via A14, or avoid conversion and keep the extended-real
identity.

Leaves:

- equilibrium finite-energy or harmonic-measure polar-invisibility theorem;
- PT3 singleton polarity;
- source measure/potential convention.

### 4. Convert and preserve one witness

Apply the local A10 conversion on the same complement `H \ N_a`. For finitely
many poles, take the finite union of the named `N_a` sets and apply A5; do not
rebuild a fresh exceptional set per clause.

## Honest status

`source-required`.

The exact blocker is whether the source supplies genuine componentwise
finiteness and atomlessness on one common q.e. complement. Local set and
conversion bookkeeping is not a substitute.
