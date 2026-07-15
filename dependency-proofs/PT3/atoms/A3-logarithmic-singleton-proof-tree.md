---
id: "A3-logarithmic-singleton-proof-tree"
package: "PT3"
kind: "structural"
status: "unclassified"
depends_on: []
history: [{"status": "unclassified", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Logarithmic singleton witness: depth-first proof tree

## Target

For `a in ℂ`, define the extended-real function

```text
u_a(z) = -infinity       if z = a,
         log ||z-a||     otherwise.
```

Show that `u_a` is subharmonic on `ℂ`, never `+infinity`, is not identically
`-infinity`, and has `{a}` as its `-infinity` locus. This makes every
singleton polar under the shared PT3 predicate.

## Tree

### 1. Define the extended-real kernel

1. Define the piecewise function without using `Real.log 0` as the value at
   the singularity.
2. Prove the two branches agree with the canonical `logNormE` definition.
3. Prove the function never takes `+infinity`.

Leaves:

- `z=a` iff `||z-a||=0`;
- positivity and finiteness of `||z-a||` when `z != a`;
- extended-real coercion of the finite real logarithm;
- explicit value `u_a(a)=-infinity`.

### 2. Identify the singular set and nontriviality

1. If `z=a`, the definition gives `u_a(z)=-infinity`.
2. If `z != a`, the norm is strictly positive and finite, so the logarithm
   is a finite real value.
3. Therefore the `-infinity` locus is exactly `{a}`.
4. Evaluate at `a+1`: `||a+1-a||=1` and `log 1=0`, so the witness is not
   identically `-infinity`.

These are fully local real/norm/order leaves once the canonical definition is
fixed.

### 3. Prove subharmonicity

Translate the standard planar logarithmic-kernel theorem to the selected
`SubharmonicOn` definition. The proof must check the mean-value inequality on
every disk and the behavior at the logarithmic pole.

First unresolved classical leaf:

- the extended-real theorem that `z ↦ log ||z-a||`, with value `-infinity`
  at `a`, is subharmonic on the plane;
- exact agreement between the source's normalization and `logNormE`.

Do not replace this leaf with the totalized real function `Real.log ||z-a||`.

### 4. Construct polarity

Use the witness from steps 1–3 and the exact `isPolar` definition to construct
`singleton_isPolar a`. A14 may then use this local polarity fact; PT2 should
not carry a duplicate singleton-polar assumption.

## Honest status

`source-required`.

All endpoint, locus, and nontriviality arithmetic is local. The only
remaining mathematical source leaf is logarithmic-kernel subharmonicity under
the project convention.
