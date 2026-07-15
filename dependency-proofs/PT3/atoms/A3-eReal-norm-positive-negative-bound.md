---
id: "A3-eReal-norm-positive-negative-bound"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
source: "formalization/Formalization/EHP/Dependencies/ERealFiniteAE.lean"
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3ENormParts.lean"
history: [{"status": "needs-check", "date": "2026-07-15", "observation": "formalized the endpoint-safe norm bound by positive and negative parts; narrow check pending"}, {"status": "proven", "date": "2026-07-15", "observation": "narrow check succeeded for the standalone endpoint-safe norm bound"}, {"status": "needs-check", "date": "2026-07-15", "observation": "full proven-atom audit found eRealNorm unresolved in the Lean environment"}, {"status": "proven", "date": "2026-07-15", "observation": "repaired the namespace import and real absolute-value cases; narrow check succeeded"}]
---
# A3 child: endpoint-safe norm bound by positive and negative parts

## Statement

For finite `x : EReal`, `eRealNorm x` is bounded by the sum of its positive and
negative real parts.

## Proof

The finite branch of `eRealNorm` is `ENNReal.ofReal |x.toReal|`. After opening
the namespace defining `eRealNorm`, use nonnegativity of both maxima and
`ENNReal.ofReal_add`; the identity
`|t| = max t 0 + max (-t) 0` is proved by splitting on the sign of `t`.

## Dependencies

- `eRealNorm` from `ERealFiniteAE`;
- elementary real absolute-value decomposition.

## Status

`proven`. This does not establish either part's integrability.

## Lean verification

The intended check is:

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ENormParts.lean`
