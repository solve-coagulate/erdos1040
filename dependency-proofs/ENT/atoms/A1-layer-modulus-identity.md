---
id: "A1-layer-modulus-identity"
package: "ENT"
kind: "lean"
status: "proven"
depends_on: []
history: [{"status": "proven", "observed": "2026-07-15"}]
lean_file: "formalization/Formalization/EHP/Dependencies/A1LayerModulus.lean"
---
# A1 source atom: modulus of the double exponential

## Status

`proven`

## Statement

For `ζ=x+iy`,

\[
\left|\exp(\exp ζ)\right|=\exp(e^x\cos y).
\]

## Human proof

Write `exp ζ=e^x(\cos y+i\sin y)`. The real part of `exp(exp ζ)`'s
exponent is therefore `e^x cos y`. The complex-exponential modulus identity
`|exp w|=exp(Re w)` gives the claim directly.

## Dependencies and smaller children

- Euler's formula for `exp(x+iy)`;
- `|exp w|=exp(Re w)`;
- identification of `Re(exp(x+iy))` with `e^x cos y`.

## Source correspondence

This is the displayed decay identity used after (6.5) in NPS §6.1, p. 26,
and is the first step in the source's boundedness argument for the Cauchy
transform.

## Lean proof and verification

[`A1LayerModulus.lean`](../../../formalization/Formalization/EHP/Dependencies/A1LayerModulus.lean)

Checked successfully with the repository-local toolchain:

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1LayerModulus.lean
```

The proof uses Mathlib's complex-exponential modulus and real-part identities;
it does not formalize the Cauchy-transform estimate.
