# PT1 source implementation: proof-body draft

## Status

`in-progress`. The local adapter is complete; this document fixes the exact
source theorem package it must consume. The classical potential-theory facts
remain to be proved locally or imported with attribution.

## Construction order

For compact `K`, write `H := filledHull K` and define the PT1 equilibrium
measure by `equilibriumMeasure K := equilibriumMeasureOf H`. This choice is
deliberate: Frostman's theorem is applied to `H` itself, so the q.e. identity
already has the whole filled hull as its domain.

1. `PT1Geometry.filledHull_isCompact` supplies compactness of `H`.
2. `PT1Geometry.subset_filledHull'` supplies `K ⊆ H`.
3. `PT1Geometry.frontier_filledHull_subset` supplies
   `frontier H ⊆ K`.
4. `PT1Capacity.Source.capacity_filledHull` transfers `capacity K = 1` to
   `capacity H = 1`.
5. The equilibrium source theorem supplies probability and support on
   `frontier H`.
6. The named extended-real Frostman witness supplies the q.e. identity and
   componentwise finite canonical kernel integrals on `H` away from one polar
   exceptional set.
7. The Green source theorem supplies the exterior identity, positivity, and
   continuity on `Hᶜ`.

The code-level transfer in `PT1Adapter.lean.draft` follows this order and
does not invoke a continuation theorem across bounded complementary
components.

## Sign and normalization calculation

The cited source convention is

```text
U_source = ∫ log(1 / |z-w|) dμ(w),   cap(H) = exp(-V_H).
```

The project convention is `U_project = -U_source`, hence

```text
U_project^(ω_H) = log cap(H)       q.e. on H,
U_project^(ω_H) = log cap(H) + g_H on Hᶜ.
```

After the capacity-one hypothesis has been transported to `H`, `log 1 = 0`
gives exactly the two PT1 identities. The constant is not removed earlier.

## Support transfer proof

If `μ (frontier H)ᶜ = 0` and `frontier H ⊆ K`, then
`Kᶜ ⊆ (frontier H)ᶜ`. Measure monotonicity therefore gives `μ Kᶜ = 0`.
This is the entire support-transfer argument in the adapter; outer-boundary
support is not silently strengthened to support on `K`.

## Shared-potential boundary

The equilibrium source must provide

```lean
ExtendedQEPotentialWitness pt3.isPolar μ H
  kernel.extendedLogPotential μ (fun _ ↦ (0 : EReal))
```

This single witness carries the exceptional-set polarity, the extended-real
identity, componentwise kernel finiteness, and atomlessness on the same
complement. The last two fields are required by the shared conversion layer;
they are not inferred from the q.e. identity.

The witness contains the exceptional set, its polarity, the extended-real
identity, and finiteness off that set. The shared kernel package then proves
real Bochner integrability and conversion under explicit singleton-nullness;
PT1 does not define a second logarithmic potential convention.

## Remaining source proofs

The unresolved source obligations are exactly: compact filled-hull topology
and capacity invariance, equilibrium-measure existence and outer-boundary
support, Frostman's theorem on `H`, and the exterior Green facts. These are
listed individually in the PT1 source ledger. No totalized function outside
the compact capacity-one domain may be used to discharge any of them.
