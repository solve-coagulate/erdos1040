---
id: "A1-cauchy-translation-norm-identity"
package: "ENT"
kind: "lean"
status: "proven"
depends_on: []
lean_file: "formalization/Formalization/EHP/Dependencies/A1CauchyTranslationNormIdentity.lean"
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "recovered the translated norm identity for the Cauchy kernel"}, {"status": "proven", "observed": "2026-07-15", "observation": "proved and narrow-checked the translated norm identity"}]
---


# A1 source atom: translated norm identity

## Statement

For `z,w∈ℂ`, if `u=w-z`, then

```text
|w-z| = |u|.
```

Therefore the translation `u=w-z` sends `|w-z|<1` to `|u|<1` and sends the
punctured kernel factor `1/|w-z|` to `1/|u|`.

## Human proof

This is immediate from the definition `u=w-z`; substituting the definition
into the left-hand side yields `|u|`. The disk and puncture assertions follow
by replacing equal quantities in the inequalities, and positivity permits
the same replacement after taking reciprocals away from `u=0`.

## Dependencies and smaller children

- substitution for the translation variable `u=w-z`;
- equality substitution in strict inequalities;
- reciprocal order on positive real numbers for the kernel factor.

## Source correspondence and verification

This is the geometric identity used in the local Cauchy-kernel translation
step following NPS (6.5), Section 6.1, p. 26. The scalar identity is checked
independently of the planar complex-measure interface.

## Lean verification

Checked with:

```text
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1CauchyTranslationNormIdentity.lean
```
