# PT3 source implementation: proof-body draft

## Status

`in-progress`. This is the source-facing proof package, not a claim that
Mathlib already contains planar extended-real subharmonic theory. The local
constructor is complete once the three standard source theorems listed in
the source contract have been proved or imported with exact attribution.

## Source theorem boundary

The exact core definition of `SubharmonicOn` is now local in
`PT3SubharmonicCore.lean`. The genuinely classical source facts are:

```lean
Source.locally_eRealIntegrable_on_compact
Source.subharmonic_add
logNorm_subharmonic
```

They are the standard extended-real subharmonic facts used in Ransford
§§2.5--2.6 and §3.5. They must be supplied by a faithful local development or
an attributed formal import. Area-nullness and finite-union closure are not
source fields: their proof terms are constructed in
`PT3Subharmonic.lean.draft`.

The local-integrability and addition fields explicitly require `IsConnected Ω`.
Without this restriction, global nontriviality would permit a function that is
finite on one component and identically `-∞` on another, contradicting the
claimed compact-local integrability on the second component. The PT3
construction invokes both fields only with `Ω = Set.univ`.

The logarithmic witness is canonical rather than duplicated: the source
contract and constructor use `PT3SubharmonicCore.logNormE`. The core proves
its exact `⊥`-locus, exclusion of `⊤`, and nontrivial value at `a + 1`; the
remaining source input is only the theorem that this canonical witness is
subharmonic.

The core mean-value clause includes finiteness of both positive and negative
circle integrals. This is required because the shared signed-EReal integral is
a difference of two nonnegative integrals; a finite-looking totalized
difference would not rule out `∞ - ∞`.

## Definition of the shared predicate

For a set `S`, define

```lean
isPolar S : Prop :=
  ∃ u : ℂ → EReal,
    SubharmonicOn u Set.univ ∧
    (∃ z, u z ≠ ⊥) ∧
    S ⊆ {z | u z = ⊥}
```

The explicit non-`⊥` point prevents the identically `-∞` function from
making every set polar. The `EReal` value `⊥` is used for the classical
singularity; no real-valued `log 0` convention occurs in this definition.

## Proof body: local finiteness and area nullness

For a compact `C ⊆ Ω`, apply
`locally_eRealIntegrable_on_compact` to `u`, `Ω`, and a point of `Ω` where
`u ≠ ⊥`. The generic theorem `finite_ae_of_eRealLIntegrable` then gives

```text
∀ᵐ z ∂(volume.restrict C), u z ≠ ⊥ ∧ u z ≠ ⊤.
```

Projecting the first component and using `ae_iff` for the restricted measure
gives `volume ({z | u z = ⊥} ∩ C) = 0` via
`Measure.le_restrict_apply`. For a polar witness, take

```text
C_n = Metric.closedBall (0 : ℂ) (n + 1).
```

Each `C_n` is compact and the disk exhaustion identity

```text
S = ⋃ n : ℕ, S ∩ C_n
```

is proved pointwise by choosing `n` with `‖z‖ < n`. Monotonicity gives
`volume (S ∩ C_n) = 0`, and `measure_iUnion_null` gives `volume S = 0`.
No global local-integrability statement is used before this exhaustion.

## Proof body: singleton witness

For `a : ℂ`, define

```lean
logNormE a z := if z = a then (⊥ : EReal)
                else (Real.log ‖z - a‖ : EReal)
```

`logNorm_subharmonic a` supplies subharmonicity. The witness is nontrivial at
`a + 1`, and the singleton inclusion follows by rewriting membership in
`{a}`. Thus `{a}` is polar. This is local PT3 infrastructure and removes
singleton polarity from the PT2 source contract; PT2 still needs the source
theorem that its harmonic measure gives zero mass to every polar set.

## Proof body: finite unions

For polar `S` and `T`, choose witnesses `u` and `v`. On the compact unit disk,
the two `-∞` loci have zero measure and the disk has positive measure, so
their union cannot cover it. Choose `z` where both `u z` and `v z` are finite.
The source addition theorem gives subharmonicity of `u+v`, and
`EReal.add_ne_bot_iff` gives `(u+v) z ≠ ⊥`.

If `w ∈ S`, then `u w = ⊥`; the no-`+∞` conjunct of `SubharmonicOn` gives
`v w ≠ ⊤`, so
`u w + v w = ⊥`. The same argument applies to `w ∈ T`. Hence `S ∪ T` is
polar. Induction on `Finset` gives finite-family closure. The common finite
point is essential: nontriviality of the two summands at unrelated points is
not enough for an extended-real sum witness.

## Formalization status

The core definition, constructor, and all measure-level proof bodies are present in
`PT3Subharmonic.lean.draft`. The remaining PT3 work is the source-side
formalization or attributed import of the three standard subharmonic facts,
plus the source/project polarity-convention comparison. The staging modules
and drafts have been checked; those checks validate local wiring, not the
external classical source results.
