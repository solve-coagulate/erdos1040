# PT2 adapter contract

## Purpose

This file specifies the exact one-pole source package needed to construct the
PT2 boundary after it is indexed by a selected PT1 geometry. It prevents the
harmonic-measure object from becoming accidentally polymorphic in the filled
hull.

## Source packages indexed by PT1

Fix `pt1 : CapacityGreen.PT1 isPolar`. The source is split into two packages.
For compact capacity-one `K` and `a ∉ pt1.filledHull K`, the harmonic-measure
package must provide:

```text
harmonicMeasure(pt1,K,a) : Measure ℂ
IsProbabilityMeasure (harmonicMeasure(pt1,K,a))
harmonicMeasure(pt1,K,a) Kᶜ = 0
```

The source support statement is on the outer boundary
`frontier(pt1.greenDomain K)`. Since the PT1 contract identifies
`greenDomain K` with `(filledHull K)ᶜ`, the adapter rewrites its frontier as
`frontier(pt1.filledHull K)` and transfers it to `K` using PT1’s frontier
inclusion.

The separate balayage package, indexed by that harmonic-measure package, must
then provide one named witness `N_{K,a}` such that:

```text
isPolar N_{K,a}

U^{harmonicMeasure(pt1,K,a)}(z)
  = log|z-a| - greenFunction(K,a)
```

for every `z ∈ filledHull(K) \ N_{K,a}`, together with finiteness of the
genuine extended potential on the same points and the same `N_{K,a}`. The
shared conversion layer supplies the later real-kernel integrability and
Bochner representation.

## Source-domain audit

Use Saff’s unbounded-domain balayage formulas, equations (3.14)--(3.16), with
`D` equal to the unbounded exterior component of `ℂ \ filledHull(K)` and source
measure `δ_a`. The swept measure is supported on `∂D`, has the same mass, and
the potential identity holds q.e. on `Dᶜ`, which is the whole filled hull. The
correction constant is the Green function at the pole. After the sign change
from `log(1/|·|)` to `log|·|`, this is exactly the PT2 identity. The complete
source-hypothesis and domain table is in
[`saff-balayage-audit.md`](saff-balayage-audit.md).

Pritsker’s equation (5.11), citing Saff--Totik Theorem II.4.4, remains a
normalization cross-check. It must not be used as a substitute for the
unbounded-domain statement unless its exact domain notation is matched. If a
different source formulation gives only outer-support data, the old
componentwise continuation contract in
[`../PT1/filled-hull-continuation.md`](../PT1/filled-hull-continuation.md)
is an optional fallback; it is not an assumption of the active adapter.

## Construction

Define the extended-real PT2 boundary with the source harmonic measure and
witness. The probability and support fields are copied for the compact
capacity-one/exterior-pole hypotheses. The q.e. field is obtained from the
named witness, not from a new `Classical.choose` existential. The later
real-valued potential identity is obtained only after applying the explicit
shared extended-real-to-Bochner conversion.

Finite polar unions are proved from the selected PT3 package by induction over
a finite set. For finitely many poles `a_i`, the exceptional set is
`⋃ i, N_{K,a_i}`. Linearity of the finite measure sum then gives the finite
balayage identity; no infinite interchange is needed.

## Totalization and attribution

The Lean functions are total on arbitrary `K` and `a`, but all source fields
are guarded by compactness, capacity one, and exteriority. A source adapter may
choose arbitrary total values outside that domain; it may not use those values
inside the proof.

The existence of the swept measure and the extended-real q.e. balayage identity
are still attributed potential-theory inputs until they are formally
constructed. Saff is the active source for the unbounded-domain
normalization, mass, support, and q.e. identity. Pritsker and Saff--Totik are
cross-checks and must not be cited as substitutes for matching the exact
domain and exceptional-set hypotheses. None of these sources, by the
displayed equations alone, discharges the shared exceptional-set integrability
contract; that remains a separate adapter obligation.

The null-singleton condition used when converting the source potential is not
an additional harmonic-measure field: PT3 supplies `singleton_isPolar` from
the explicit witness `log |z-a|`, and the selected harmonic-measure source
must supply only polar-set invisibility. This dependency is recorded in
[`../atomlessness-proof-draft.md`](../atomlessness-proof-draft.md).
