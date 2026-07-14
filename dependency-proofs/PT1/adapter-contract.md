# PT1 adapter contract

## Purpose

This file specifies exactly what a future Lean adapter must receive from a
capacity-theory implementation and how it constructs the PT1 boundary. It is
an adapter contract, not a new mathematical assumption for the theorem.

## Source package

The source package should expose the following objects and theorems.

### Geometry

The adapter now receives the independently auditable
`PT1Geometry.Source` package, containing `exterior`, `filledHull`, the
exterior-complement identity, openness and connectedness of the exterior
component on compact inputs, exterior containment in `Kᶜ`, closedness on
compact inputs, closed-disk containment, and interior containment of
`filledHull K \ K`. The staging theorems derive the local consequences:

```text
filledHull_isCompact :
  ∀ K, IsCompact K → IsCompact (filledHull K)

subset_filledHull : ∀ K, K ⊆ filledHull K

frontier_filledHull_subset :
  ∀ K, IsCompact K → frontier (filledHull K) ⊆ K
```

The capacity package then supplies the following locally proved consequence
from its explicit source facts:

```text
capacity : Set ℂ → ℝ

PT1Capacity.Source.capacity_filledHull :
  ∀ K, IsCompact K → capacity (filledHull K) = capacity K
```

The filled-hull operation is totalized on arbitrary sets because the Lean
boundary is total; only its compact-input consequences are used in the target
theorem.

### Equilibrium and Green data

These fields are supplied by the separate
`PT1Equilibrium.Source pt3 kernel geometry capacity` contract. It is indexed
by the already audited geometry and capacity maps; it does not redefine the
filled-hull operation.

For every compact positive-capacity input `E` (and in the active adapter use
`E=filledHull K`), provide the general source statements:

```text
equilibriumMeasureOf E : Measure ℂ
isProbability (equilibriumMeasureOf E)
equilibriumMeasureOf E (frontier (exterior E))ᶜ = 0

The source Frostman target is `log(capacity E)` q.e. on `E`, and the source
exterior target is `log(capacity K) + greenFunction K`. The adapter uses
`capacity K = 1` only when constructing the theorem-facing PT1 fields.

equilibriumWitness K : ExtendedQEPotentialWitness ...
greenDomain K = (filledHull K)ᶜ
greenFunction K : ℂ → ℝ
green_pos : ∀ z ∉ filledHull K, 0 < greenFunction K z
green_continuous : ContinuousOn (greenFunction K) (filledHull K)ᶜ
```

The witness must state, for one named polar set `N_K`, both

```text
U^{ω_K}=0 on filledHull(K) \ N_K
```

and finiteness of the genuine extended potential there. The shared conversion
layer supplies kernel integrability and the real-valued representation on the
same set. Its exterior component must state

```text
U^{ω_K}=greenFunction(K)
```

on the exterior domain, with the same potential convention as the Lean
boundary. If the classical source gives the general constant
`log(capacity K)`, the adapter specializes only after using `capacity K=1`.
The source witness is obtained by applying the equilibrium theorem to
`filledHull K` itself. Thus Saff’s compact-set Frostman theorem supplies the
filled-hull identity directly; no separate continuation lemma is part of the
active PT1 adapter. The earlier continuation route is retained only as a
fallback record in [`filled-hull-continuation.md`](filled-hull-continuation.md)
for source packages that expose a weaker domain.

## Construction of the PT1 record

Copy the total `capacity`, `filledHull`, `greenDomain`, and `greenFunction`
objects into `CapacityGreen.PT1`. Define the equilibrium measure on valid
compact capacity-one inputs from the source package. On inputs outside the
source domain, choose a total extension such as the zero measure, because the
PT1 probability, support, and q.e. fields all carry the compact capacity-one
hypotheses.

For valid `K`, define the PT1 equilibrium measure to be
`equilibriumMeasureOf (filledHull K)` and use the source equilibrium witness
with `E=filledHull K`. Restricting its domain from `filledHull K` to `K`
proves the compact q.e. field. The support theorem is obtained by composing
source support on `frontier(filledHull K)` with `frontier_filledHull_subset`.

The exterior identity is obtained by rewriting the source potential
convention and using `greenDomain K = (filledHull K)ᶜ`. The `log(capacity K)`
term disappears only after the capacity-one hypothesis is supplied.
The refactored PT1 record also exposes that its `greenDomain` is open and
connected on compact inputs; these are copied from the geometry source and
are available to the PT2 exterior-domain application.

## Obligations that cannot be hidden in the adapter

1. The source must be applied to `filledHull K`, and the adapter must prove
   `capacity (filledHull K) = capacity K`; a theorem applied only to `K` is
   insufficient for the active witness.
2. The q.e. identity and extended-potential finiteness must refer to one named
   exceptional set.
3. The shared conversion layer must supply integrability and convert to the
   real-valued `logPotential` only under proved integrability/non-atomicity
   conditions.
4. The source capacity convention must be compared with the project’s
   `log(capacity K)` convention, including the sign reversal from
   `log(1/|z-w|)`.

The adapter is complete only when each of these four obligations appears as a
named proof step or a clearly attributed imported theorem.
