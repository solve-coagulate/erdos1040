---
id: "A6-capacity-normalization"
package: "PT1"
kind: "source"
status: "source-required"
depends_on: []
history: [{"status": "source-required", "date": "2026-07-15", "observation": "created by the A6-capacity-invariance decomposition"}]
source: "Saff, Definition 1.8; project logarithmic-potential convention"
---
# A6 child: capacity normalization and sign translation

## Statement

Give the exact translation between Saff's source potential

```text
U_source^μ(z) = ∫ log(1/|z-w|) dμ(w),   capacity(E) = exp(-V_E),
```

and the project convention

```text
U_project^μ(z) = ∫ log|z-w| dμ(w),       equilibrium constant = log(capacity(E)).
```

In particular, show that the capacity equality used by A6 is invariant under
this sign change and is valid for general compact `E`, not only when its
capacity is one.

## Dependencies and source correspondence

The source normalization is Saff Definition 1.8. The project convention is
fixed in `dependency-proofs/PT1/capacity-invariance.md` and
`dependency-proofs/PT1/source-import-packet.md`. This is a convention audit,
not an additional capacity theorem.

Status is `source-required` until the imported theorem's normalization is
written explicitly and checked against the project's `capacity` map.
