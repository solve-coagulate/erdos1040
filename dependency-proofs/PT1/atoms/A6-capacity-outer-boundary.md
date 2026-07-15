---
id: "A6-capacity-outer-boundary"
package: "PT1"
kind: "source"
status: "source-required"
depends_on: []
history: [{"status": "source-required", "date": "2026-07-15", "observation": "created by the A6-capacity-invariance decomposition"}]
source: "Saff, Theorem 1.9 and the outer-boundary discussion"
---
# A6 child: capacity reduction to the outer boundary

## Statement

For every compact planar set `E` (with the precise positivity/nonpolarity
hypothesis required by the source), prove

```text
capacity(frontier(exterior E)) = capacity(E).
```

The imported statement must specify whether it includes zero-capacity sets,
how `capacity` is totalized there, and which outer-boundary definition is
used.

## Source correspondence

Saff's Definition 1.8 defines capacity through the Robin constant in the
`log(1/|z-w|)` convention. The discussion following Theorem 1.9 states that
the equilibrium measure is supported on the outer boundary and that capacity
is unchanged on passage to that outer boundary. This child records that
theorem as a separate source input; it does not infer topology from the
citation.

## Dependencies and status history

No project atom is required for the source theorem itself. Its application in
the parent additionally depends on `A6-exterior-domain-filling`. Status is
`source-required` pending an exact source statement and hypothesis audit.
