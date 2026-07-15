---
id: "A1-cauchy-complex-translation-measure"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-translation-jacobian-identity"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "recovered area-measure preservation under complex translation"}, {"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "split the measure-preservation argument at its identity-Jacobian child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-translation-jacobian-identity.md|A1-translation-jacobian-identity]]

<!-- atom-query:graph-dependencies:end -->






















































# A1 source atom: complex translation preserves planar measure

## Statement

For fixed `z∈ℂ`, the translation `T_z(w)=w-z`, viewed as a map
`ℝ²→ℝ²`, preserves planar Lebesgue measure. Thus, for every nonnegative
measurable `f`,

```text
∫⁻ f(w-z) dA(w) = ∫⁻ f(u) dA(u),
```

and the same change of variables applies to finite integrals.

## Human proof

Under `ℂ≃ℝ²`, `T_z` is an affine map with linear part the identity matrix.
Its Jacobian determinant is therefore `1`, so the affine change-of-variables
theorem gives measure preservation. The inverse translation is `u↦u+z`.

## Dependencies and smaller children

- the identification of complex translations with real affine maps;
- the affine change-of-variables theorem for Lebesgue measure;
- Jacobian determinant of the identity.

## Source correspondence and verification

This is the measure-theoretic step implicit in the local Cauchy-kernel
estimate following NPS (6.5), Section 6.1, p. 26. No Lean check is
appropriate before ENT selects a planar measure representation.
