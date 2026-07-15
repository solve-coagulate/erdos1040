---
id: "A3-local-integrability-proof-tree"
package: "PT3"
kind: "structural"
status: "unclassified"
depends_on: []
history: [{"status": "unclassified", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A3 local extended-real integrability: proof tree

## Target

If `u : Omega -> EReal` is subharmonic on connected open `Omega`, never
equals `+infinity`, and is not identically `-infinity`, then `u` has finite
extended norm integral on every compact `C subset Omega`.

The target repository predicate `ERealLIntegrable` must be proved for the
project's exact extended-real convention. This tree does not silently replace
that predicate by integrability of `u.toReal`.

## Tree

### 1. Localize the compact set

1. From compactness and `C subset Omega`, choose finitely many closed disks
   whose slightly enlarged disks lie in `Omega` and cover `C`.
2. Reduce the target to local integrability on one enlarged disk.
3. Use the subharmonic definition to obtain measurability of the relevant
   extended-real magnitude.

Leaves:

- compact exhaustion/finite subcover in `C`;
- measurability of an extended-real subharmonic function under the selected
  definition;
- finite sum and restriction rules for `ERealLIntegrable`.

### 2. Control the positive part

On each enlarged compact disk, upper semicontinuity and the prohibition of
`+infinity` give a finite upper bound for `u`. Therefore the positive part of
`u` is bounded and integrable on the disk.

Leaves:

- upper semicontinuous finite-valued-above function is bounded above on a
  compact set;
- bounded measurable functions are integrable on finite-area disks;
- conversion from an upper bound on `u` to the positive-part bound.

### 3. Control the negative part

Choose a disk compactly contained in `Omega` on which `u` is finite at one
point. Apply the subharmonic mean inequality on concentric circles and use
Fubini/Tonelli to obtain local integrability of the negative part. Propagate
the estimate across the finite disk cover.

This is the first genuinely classical node. The proof must specify whether it
uses the standard local-integrability theorem for subharmonic functions,
Riesz decomposition, or a direct circle-mean/Fubini argument.

Leaves/source obligation:

- exact local-integrability theorem, including its definition of
  subharmonicity and its treatment of `-infinity` values;
- if proved directly, the finite-circle mean estimate and the Tonelli step
  controlling the negative part;
- existence of a finite point in a positive-area disk, obtained from the
  non-identically-`-infinity` hypothesis and measurability.

### 4. Package the extended-real predicate

Combine positive- and negative-part finiteness, then construct the repository
`ERealLIntegrable` witness on `volume restrict C`. Check that no coercion to
`Real` erases either endpoint.

## Honest status

`source-required`.

The positive-part and packaging leaves are elementary once the exact local
subharmonic API is fixed. The negative-part theorem remains the named
external mathematical blocker; a Lean source contract for it is not proof
evidence.
