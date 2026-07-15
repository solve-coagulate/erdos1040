---
id: "A1-cauchy-reciprocal-far-field"
package: "ENT"
kind: "lean"
status: "proven"
depends_on: []
lean_file: "formalization/Formalization/EHP/Dependencies/A1CauchyReciprocalFarField.lean"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the scalar reciprocal comparison used in the Cauchy far field"}, {"status": "proven", "date": "2026-07-15", "observation": "proved and narrow-checked the scalar reciprocal inequality"}]
---
# A1 source atom: reciprocal bound away from the diagonal

## Statement

For `z, ζ ∈ ℂ`, if `1 ≤ |z-ζ|`, then

```text
1 / |z-ζ| ≤ 1.
```

## Human proof

The norm is positive under the hypothesis. Multiplying the desired inequality
by `|z-ζ|` reduces it to `1≤|z-ζ|`, which is the assumption. This elementary
comparison is uniform in the evaluation point `z`.

## Dependencies and smaller children

- positivity of `|z-ζ|` when it is at least one;
- order-preservation under multiplication by a positive real;
- reciprocal notation for positive real numbers.

## Source correspondence and verification

This recovers the scalar step in the far-field half of the “boundedness
readily follows” assertion after NPS (6.5), §6.1, p. 26. The scalar claim is
formally checked independently of the surrounding planar integral interface.

## Lean verification

Checked with:

```text
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1CauchyReciprocalFarField.lean
```
