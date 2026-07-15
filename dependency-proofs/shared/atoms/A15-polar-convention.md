---
id: "A15-polar-convention"
package: "shared"
kind: "source"
status: "source-required"
depends_on: []
history: [{"status": "source-required", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A15 atom: source polarity equals the shared PT3 polarity

## Status

`source-required`

The translation target is explicit, but the capacity-zero/subharmonic-polar
equivalence has not been proved or imported with matched conventions.

## Statement

For every exceptional set `S` used by PT1 or PT2,

```text
sourceIsPolar(S) ↔ PT3.isPolar(S).
```

When the source defines q.e. by outer logarithmic capacity, this reduces to

```text
source outer capacity(S) = 0 ↔ S is contained in the -∞ locus
of a nontrivial extended-real subharmonic function.
```

## Human proof decomposition

For polar-to-capacity, apply the standard theorem that the `-∞` locus of a
nontrivial subharmonic function has capacity zero. For capacity-to-polar,
use the standard capacity-zero construction of subharmonic potentials (or
import the theorem directly), taking care that the resulting sum is not
identically `-∞`. Match outer capacity, compact capacity, and the source
definition of q.e.; they cannot be silently interchanged.

Once equivalence is established, translate one source exceptional set to the
shared PT3 predicate and retain that same set for the identity, integrability,
and atomlessness clauses. Do not create independent exceptional sets for
these fields.

## Dependencies

- PT3’s exact `isPolar` definition;
- source outer-capacity/q.e. definition;
- subharmonic `-∞`-locus theorem and capacity-zero converse;
- A10/A14 shared witness semantics.

## Source obligation

Identify the exact Ransford theorem or other authoritative result for both
directions and record its outer-capacity convention. The archived
coauthored article is context only, not evidence for this equivalence.

## Acceptance test

Construct the explicit source/project equivalence and use it in both PT1 and
PT2 witness adapters. A matching field name or compiled adapter is not proof
of convention equivalence.
