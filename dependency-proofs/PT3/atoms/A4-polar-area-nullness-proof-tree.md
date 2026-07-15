---
id: "A4-polar-area-nullness-proof-tree"
package: "PT3"
kind: "structural"
status: "unclassified"
depends_on: []
history: [{"status": "unclassified", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A4 polar area-nullness: depth-first proof tree

## Target

If `S` is polar in `ℂ`, then its two-dimensional Lebesgue measure is zero.

## Tree

### 1. Unpack the witness

Choose a subharmonic `u : ℂ -> EReal`, not identically `-infinity`, with
`S ⊆ {z : u z = -infinity}`. For each closed disk `D_n` of radius `n+1`,
apply A3 local extended-real integrability to `u` on `D_n`.

Leaves:

- exact `isPolar` witness unpacking;
- compactness of `D_n` and `D_n ⊆ ℂ`;
- A3 local-integrability tree;
- measurability of the `-infinity` level set.

### 2. Convert finite norm integral to null singular set

For a finite extended-real norm integral on `D_n`, prove

`area({z in D_n : u(z) = -infinity}) = 0`.

The proof is by contradiction: positive measure of the `-infinity` level set
forces the nonnegative extended norm to have infinite integral.

Leaves:

- measurability of the level set;
- [finite norm integral implies null `-∞` level](A4-singular-level-null-from-integrability.md);
- restriction of planar volume to `D_n`;
- the integral lower bound for a nonnegative extended-real function equal to
  `+infinity` on a positive-measure set;
- monotonicity of measure under subset inclusion.

This is the exact measure-theoretic bridge; “finite almost everywhere” must
not be asserted without proving it from `ERealLIntegrable`.

### 3. Exhaust the plane

1. `S ∩ D_n` is null because it is contained in the witness's singular set.
2. The closed disks cover `ℂ`.
3. Use countable-union nullness to conclude `area(S)=0`.

Leaves:

- [restricted witness nullity](A4-restricted-witness-null.md);
- [closed-disk exhaustion](A4-closed-disk-exhaustion.md);
- [countable null union](A4-countable-null-union.md);
- disk-cover identity;
- countable subadditivity/null-union theorem;
- null subset and union-measure rules.

## Honest status

`assembly` conditional on A3. No source fact beyond A3 is hidden here.
