# PT1 source-import packet

## Purpose

This packet is the source-facing handoff for the PT1 dependency. It separates
the classical potential-theory results from the local Lean adapter and lists
the exact obligations that must be discharged before PT1 can move from a
conditional input to a proved or formally imported dependency.

The active project convention is

```text
U^μ(z) = ∫ log |z-w| dμ(w).
```

Saff uses `log(1/|z-w|)`, so the adapter negates the source potential. The
constant is retained until `capacity K = 1` is explicitly used:

```text
U_project^{ω_K} = log(capacity K)       q.e. on filledHull K,
U_project^{ω_K} = log(capacity K) + g_K on the exterior.
```

## Packet A6: filled hull and capacity

### Classical input

For compact `K`, the unbounded complementary component `Ω_K` is open,
connected, and contains the complement of a closed disk. Its complement
`H_K = Ω_Kᶜ` is the filled hull, is compact, contains `K`, and has
`frontier H_K ⊆ K`. The logarithmic capacity is invariant under filling:

```text
capacity(H_K) = capacity(K).
```

The capacity equality is a genuine potential-theory result; it is not a
consequence of compactness. A source import must state whether it derives the
equality from equality of outer boundaries, equality of Green domains, or a
polynomial-hull invariance theorem.

### Lean target

The local contracts are split as follows:

```text
PT1Geometry.Source
PT1Geometry.filledHull_isCompact
PT1Geometry.subset_filledHull'
PT1Geometry.frontier_filledHull_subset
PT1Capacity.Source.capacity_eq_outerBoundary
PT1Capacity.Source.capacity_filledHull
PT1Capacity.Source.capacity_filledHull_eq_one
```

The first three named theorems are local consequences of the explicit
topology fields. `capacity_filledHull` is a local equality chain from
`capacity_eq_outerBoundary` and the geometry field
`exterior_filledHull_eq`; `capacity_filledHull_eq_one` is a checked rewrite
consequence. Those two classical facts and the capacity normalization remain
source-facing.

### Import/proof acceptance criteria

The source package must identify the exact definition of the exterior
component, prove that it is the same component used by the Green-function
source, and state the compactness hypotheses on every result. It must also
show that the source capacity normalization agrees with the project capacity;
capacity one cannot be used to hide a normalization mismatch. In particular,
the source proof must supply capacity reduction to the frontier of the
selected exterior component and the fact that filling preserves that exterior
component; the Lean equality chain does not prove either classical fact.

## Packet A7: equilibrium measure and Frostman identity

### Classical input

For compact positive-capacity `E`, supply an equilibrium probability measure
`ω_E`, supported on the outer boundary of `E`, and an exceptional polar set
such that the source Frostman identity holds q.e. on all of `E`. The active
PT1 route applies this theorem with `E = H_K`, not merely with `E = K`.

After sign conversion and capacity one, the required identity is

```text
U_project^{ω_{H_K}} = 0 q.e. on H_K.
```

The source support is on the outer boundary
`frontier (exterior E)`, which the geometry package records as contained in
the ordinary frontier. The adapter then transfers it to `K` using the two
explicit inclusions
`frontier (exterior H_K) ⊆ frontier H_K ⊆ K`.

### Lean target

The source contract is

```text
PT1Equilibrium.Source.equilibriumMeasureOf
PT1Equilibrium.Source.equilibriumMeasureOf_isProbability
PT1Equilibrium.Source.equilibriumMeasureOf_supportedOnOuterBoundary
PT1Equilibrium.Source.equilibriumPotentialWitness
```

`equilibriumPotentialWitness` returns one
`ExtendedQEPotentialWitness`. Its named exceptional set carries, on the same
complement, the project-polar fact, the extended-real identity,
componentwise positive/negative kernel finiteness, and atomlessness. The
adapter then invokes the source record at `H_K` and transfers support to `K`.

### Import/proof acceptance criteria

The source result must provide the identity on the whole filled hull, not
only on `K` or on the outer boundary. If source q.e. notation is existential,
the imported or local theorem must expose one named exceptional set shared by
the identity, canonical kernel finiteness, and atomlessness. A separately
chosen null set is not an acceptable substitute.

## Packet A9: exterior Green function

### Classical input

On the unbounded component `Ω_K = H_Kᶜ`, the Green function satisfies

```text
U_project^{ω_{H_K}}(z) = log(capacity K) + g_K(z).
```

It is positive on the exterior and continuous there. At capacity one this
specializes to `U_project = g_K`. The source definition and asymptotic
normalization must use the same unbounded component as Packet A6.

### Lean target

The source contract exposes the general positive-capacity statements:

```text
PT1Equilibrium.Source.greenFunction
PT1Equilibrium.Source.greenFunction_pos_on_filledHull
PT1Equilibrium.Source.greenFunction_continuousOn_filledHull_compl
PT1Equilibrium.Source.equilibriumExteriorIdentity
```

The adapter defines `greenDomain K := (filledHull K)ᶜ` and proves its open and
connected fields from `PT1Geometry`. It specializes the source positivity,
continuity, and exterior identity at `capacity K = 1`; the source identity
retains the general `log(capacity K)` constant until that specialization.

### Import/proof acceptance criteria

The source must identify the domain as the unbounded exterior component and
must state positivity, continuity, and the potential normalization with the
same sign convention. A total Lean function called `greenFunction` without
these source facts is not an implementation.

## Shared packets A10, A14, and A15

The classical source theorem must also discharge the following cross-cutting
conditions:

| ID | Required fact | Lean boundary |
| --- | --- | --- |
| A10 | The genuine extended-real potential agrees with the real Bochner potential wherever the PT1 adapter uses it | `PotentialKernelConversion` and `PotentialKernelIntegrability` |
| A14 | The equilibrium measure gives zero mass to each logarithmic singularity on the named exceptional-set complement, or the source identity is kept entirely extended-real | `ExtendedQEPotentialWitness.atomless_off_exceptional` |
| A15 | The source polar/q.e. convention agrees with the PT3 project predicate | `PolarConvention.Source` and `PolarConvention.SourceExtendedQEWitness` |

The local conversion proofs compile once their hypotheses are supplied. They
do not prove finite energy, atomlessness, capacity-zero/polar equivalence, or
the source extended-real semantics. Those remain explicit source obligations.

## Current status

`needs-check`: the Saff source anchors and sign/normalization translation have
been recorded, and the local PT1 staging contracts and adapters pass the
foreground dependency audit. No Lean theorem implementing planar capacity,
equilibrium-measure existence, Frostman theory, Green regularity, or the
source q.e. witness has yet been added. The public theorem therefore remains
an explicitly conditional reduction.
