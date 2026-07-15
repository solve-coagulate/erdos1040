---
id: "A1-cosine-endpoint-evaluations"
package: "ENT"
kind: "source"
status: "proven"
depends_on: []
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "recovered special-angle endpoint values"}, {"status": "proven", "observed": "2026-07-15", "observation": "formalized both endpoint values and passed the canonical narrow check"}]
lean_file: "formalization/Formalization/EHP/Dependencies/A1CosineEndpointEvaluations.lean"
---
# A1 source atom: transition cosine endpoint values

## Status

`proven`

## Statement

\[
\cos(2\pi/3)=-1/2,\qquad \cos(4\pi/3)=-1/2.
\]

These are the endpoint values needed for the vertical transition-layer
estimate.

## Human proof

Use the standard special-angle values and the identity
`cos(2π-t)=cos t`: `cos(2π/3)=-1/2`, while
`cos(4π/3)=cos(2π-2π/3)=-1/2`.

## Dependencies and smaller children

- standard trigonometric special-angle values;
- cosine symmetry `cos(2π-t)=cos t`.

No smaller repository atom is currently needed.

## Source correspondence

This supplies the endpoint evaluations compressed in the decay argument after
NPS (6.5), Section 6.1, p. 26.

## Lean proof and verification

The endpoint identities are formalized in
[`A1CosineEndpointEvaluations.lean`](../../../formalization/Formalization/EHP/Dependencies/A1CosineEndpointEvaluations.lean).
The proof reduces the angles to `π ± π/3` and uses Mathlib's exact
special-angle identities.

Checked successfully with:

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1CosineEndpointEvaluations.lean
```
