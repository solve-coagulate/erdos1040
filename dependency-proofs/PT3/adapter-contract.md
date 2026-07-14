# PT3 source-adapter contract

## Purpose

This is the smallest source package from which the shared PT3 predicate and
its two fields can be constructed. It separates the classical subharmonic
theory from the elementary measure-theoretic assembly. It is a contract for a
future implementation or attributed verified import, not an assertion that
the current Lean project already contains these results.

## Shared definition

Work with signed extended-real values `EReal`, with the classical
subharmonic convention that a subharmonic function may take `-∞` but never
`+∞`. For an open set `Ω ⊆ ℂ`, write

```text
SubharmonicOn u Ω
```

for the standard upper-semicontinuity and mean-value predicate, together with
the no-`+∞` condition. Define the common polar predicate by

```text
isPolar S : Prop :=
  ∃ u : ℂ → EReal,
    SubharmonicOn u Set.univ ∧
    (∃ z, u z ≠ -∞) ∧
    S ⊆ {z | u z = -∞}.
```

The non-`-∞` witness is part of the definition. It rules out the degenerate
interpretation in which the identically `-∞` function makes every set polar.

## Required subharmonic source theorems

These fields are isolated in the Lean staging module
`PT3SubharmonicSource.lean.draft`. The constructor module does not add any
source assumptions when it derives the PT3 outputs.

The local subharmonic development must provide the following results.

### Finite-a.e. theorem

For a nontrivial subharmonic function and every compact `C ⊆ Ω`, provide

```text
subharmonic_local_eRealIntegrable_on_compact :
  SubharmonicOn u Ω →
  IsConnected Ω →
  (∃ z ∈ Ω, u z ≠ -∞) →
  IsCompact C → C ⊆ Ω →
  ERealLIntegrable u (volume.restrict C).
```

The compiled generic measure lemma `finite_ae_of_eRealLIntegrable` then gives
the finite-a.e. consequence, and the PT3 adapter derives the null-set
conclusion by restriction-measure monotonicity. In particular, integrability
of `u.toReal` alone is not enough, because the totalized `toReal` map sends
both extended infinities to finite real values.

### Addition theorem

Provide a closure theorem of the form

```text
subharmonic_add :
  SubharmonicOn u Set.univ →
  SubharmonicOn v Set.univ →
  IsConnected Set.univ →
  (∃ z, u z ≠ -∞ ∧ v z ≠ -∞) →
  SubharmonicOn (fun z => u z + v z) Set.univ.
```

If the local subharmonic API uses a different nontriviality hypothesis, the
adapter must prove that hypothesis from the finite-a.e. theorem on a disk of
positive area. It must not rely on an undefined `-∞ + +∞` convention.

## Construction of the area field

Assume `isPolar S`, and choose a witness `u`. For every `n ≥ 1`, apply the
finite-a.e. theorem to the compact disk
`C_n = closedBall (0 : ℂ) n`. Since `S ∩ C_n` is contained in the `-∞`
locus inside `C_n`, measure monotonicity gives

```text
volume (S ∩ C_n) = 0.
```

The disks `C_(n+1)` cover `ℂ`. Therefore

```text
S = ⋃ n : ℕ, (S ∩ C_(n+1)),
```

and the countable-union null theorem gives `volume S = 0`. This is the local
proof of

```text
polarSets_have_area_zero : ∀ S, isPolar S → volume S = 0.
```

The only measure facts needed after the source finite-a.e. theorem are:

1. compactness of closed disks;
2. the countable disk exhaustion of the complex plane;
3. restriction-measure monotonicity;
4. countable unions of null measurable sets remain null.

## Construction of finite-union closure

Let `S` and `T` have witnesses `u` and `v`. Choose a fixed open disk `D` of
positive area. The finite-a.e. theorem implies that the sets where `u` and
`v` are finite each have full measure in `D`; their intersection therefore
has full measure and is nonempty. At a common finite point the sum witness is
not identically `-∞`. The addition theorem gives a subharmonic sum, and

```text
S ∪ T ⊆ {z | (u + v) z = -∞}.
```

Thus `S ∪ T` is polar. Induction over a finite set gives the exact PT2 field:

```text
finitePolarUnion :
  ∀ F : Finset (Set ℂ),
    (∀ S ∈ F, isPolar S) →
    isPolar (⋃ S ∈ F, S).
```

No countable-union closure is used or claimed.

## PT3 constructor

Once the source theorems above are available, the legacy constructor is

```text
pt3_legacy : ExternalInputs.PT3 := {
  isPolar := isPolar,
  polarSets_have_area_zero := polar_area_zero
}
```

The refactored constructor additionally exports the finite-union theorem:

```text
pt3_refactored : RefactoredBoundary.PT3 := {
  isPolar := isPolar,
  polarSets_have_area_zero := polar_area_zero,
  finitePolarUnion := finite_polar_union
}
```

The constructors have no theorem-valued assumption beyond the named
subharmonic source results. The source convention for polarity must be
checked against the exceptional sets supplied by PT1 and PT2 before this
predicate is used as the shared interface.

## Remaining external boundary

The unresolved item is not the disk-exhaustion argument. It is the faithful
formal construction of `SubharmonicOn`, the finite-a.e. theorem, and the sum
theorem (or an attributed verified import of exactly those results). No
`axiom`, `sorry`, `admit`, empty predicate, or totalized real logarithm can
serve as their replacement.
