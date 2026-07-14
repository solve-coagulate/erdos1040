# PT3 Lean API draft: subharmonic witnesses and polar sets

## Purpose

This is the formal API that the PT3 implementation needs. It is deliberately
not a collection of axioms: each item is a named theorem to be proved in the
local subharmonic development or imported from an attributed formal library.
The current `ExternalInputs.PT3` record remains the final theorem boundary
until these declarations are implemented.

## Proposed witness vocabulary

Use mathlib's signed extended-real type `EReal` for subharmonic values, but
restrict it to the classical codomain `[-∞,+∞)` by requiring that the value is
never `⊤`. The local core provides a predicate for an open planar set `Ω` of
the form

```lean
SubharmonicOn (u : ℂ → EReal) (Ω : Set ℂ) : Prop
```

The local core module now provides this predicate with the standard
upper-semicontinuity and mean-value inequality, the possibility that `u` is
identically `⊥`, and the no-`+∞` condition built into the definition. Its
circle mean is the canonical signed-EReal integral over normalized
push-forward Lebesgue measure on one angular period. The source contract
therefore contains only the remaining classical theorems: local
integrability, addition, and the logarithmic singleton witness. The core
definition also requires both positive and negative circle integrals to be
finite before using their signed difference, so it cannot hide an `∞ - ∞`
mean-value computation.

Define the shared polar predicate mathematically by

```lean
def isPolar (S : Set ℂ) : Prop :=
  ∃ u : ℂ → EReal,
    SubharmonicOn u Set.univ ∧
    (∃ z, u z ≠ ⊥) ∧
    S ⊆ {z | u z = ⊥}
```

The non-`⊥` witness is essential. It prevents the identically `-∞`
function from making every set polar.

## Required source/local lemmas

The subharmonic module must expose the following theorem-shaped results.

Use the shared `ERealLIntegrable` predicate from
`formalization/Formalization/EHP/Dependencies/ERealFiniteAE.lean.draft`,
rather than applying the ordinary normed-space `LocallyIntegrableOn` to
`EReal`. It integrates an extended norm which is infinite at either endpoint:

```lean
def eRealNorm (x : EReal) : ℝ≥0∞ :=
  if x = ⊥ ∨ x = ⊤ then ⊤ else ENNReal.ofReal |x.toReal|

structure ERealLIntegrable (u : α → EReal) (μ : Measure α) : Prop where
  measurable : Measurable (fun x ↦ eRealNorm (u x))
  finite : (∫⁻ x, eRealNorm (u x) ∂μ) ≠ ∞
```

The source/local theorem is then:

```lean
theorem SubharmonicOn.locallyIntegrableEReal_of_exists_ne_bot
    {u : ℂ → EReal} {Ω : Set ℂ}
    (hu : SubharmonicOn u Ω)
    (hΩ : IsConnected Ω)
    (hne : ∃ z ∈ Ω, u z ≠ ⊥)
    (C : Set ℂ) (hC : IsCompact C) (hCΩ : C ⊆ Ω) :
    ERealLIntegrable u (volume.restrict C)
```

For the measure argument it is enough to expose the finite-a.e. consequence
directly, avoiding an informal conversion from signed extended reals to a
real-valued `L¹` function:

```lean
theorem SubharmonicOn.finite_ae_on_compact
    {u : ℂ → EReal} {Ω C : Set ℂ}
    (hu : SubharmonicOn u Ω)
    (hΩ : IsConnected Ω)
    (hne : ∃ z ∈ Ω, u z ≠ ⊥)
    (hC : IsCompact C) (hCΩ : C ⊆ Ω) :
    ∀ᵐ z ∂volume.restrict C, u z ≠ ⊥
```

The generic theorem `finite_ae_of_eRealLIntegrable` first uses mathlib’s
`ae_lt_top` and then the definition of `eRealNorm` to obtain both
`u z ≠ ⊥` and `u z ≠ ⊤` almost everywhere. The finite-a.e. theorem must use
this extended norm; integrability of `u.toReal` alone would not distinguish
the two infinite values.

The finite-union proof needs closure under addition on a connected open
domain:

```lean
theorem SubharmonicOn.add
    {u v : ℂ → EReal} {Ω : Set ℂ}
    (hu : SubharmonicOn u Ω) (hv : SubharmonicOn v Ω)
    (hΩ : IsConnected Ω)
    (hne : ∃ z ∈ Ω, u z ≠ ⊥ ∧ v z ≠ ⊥) :
    SubharmonicOn (fun z ↦ u z + v z) Ω
```

If the library’s addition theorem uses a different side condition, the
adapter must state that condition and prove it from the finite-a.e. theorem;
it must not silently use an undefined `⊥ + x` convention.

The PT2 atomlessness route also needs the singleton witness. It should be a
local theorem of the same subharmonic development, not an additional external
assumption:

```lean
def logNormE (a z : ℂ) : EReal :=
  if z = a then ⊥ else (Real.log ‖z - a‖ : EReal)

The definition is materialized once in `PT3SubharmonicCore`; the source
contract refers to that canonical definition. The core also proves
`logNormE_eq_bot_iff`, `logNormE_ne_top`, and
`logNormE_ne_bot_at_add_one`, so the exceptional value and nontriviality
checks are not duplicated in the adapter.

theorem singleton_isPolar (a : ℂ) : isPolar {a} := by
  refine ⟨logNormE a, logNorm_subharmonic a, ?_, ?_⟩
  · exact ⟨a + 1, by simp [logNormE]⟩
  · intro z hz
    simpa [logNormE] using hz
```

The only source/local input in this lemma is the standard fact that
`log ‖z-a‖`, with value `-∞` at `a`, is subharmonic. The witness is finite at
`a+1`, so the nontriviality side condition is proved explicitly.

Finally, the measure layer needs the standard countable exhaustion facts for
`closedBall (0 : ℂ) n` and monotonicity of volume.

## PT3 derivation against the API

Assume `isPolar S`. Choose `u`, `hu`, `hne`, and `hS` from the definition.
For each `n ≥ 1`, apply `finite_ae_on_compact` to
`C_n = closedBall (0 : ℂ) n`. It gives

```text
volume ({z ∈ C_n | u z = ⊥}) = 0.
```

Since `S ∩ C_n` is contained in this set, monotonicity gives
`volume (S ∩ C_n)=0`. The identity

```text
S = ⋃ n : ℕ, (S ∩ closedBall (0 : ℂ) (n + 1))
```

and countable-union nullness give `volume S=0`. This constructs

```lean
def pt3 : ExternalInputs.PT3 where
  isPolar := isPolar
  polarSets_have_area_zero := polar_area_zero
```

For finite unions, choose witnesses `u` and `v` for `S` and `T`. The finite-a.e.
lemma gives a point in a positive-area disk where both are finite. The addition
theorem then gives a nontrivial subharmonic witness `u+v`, and

```text
S ∪ T ⊆ {z | (u+v) z = ⊥}.
```

Induction supplies the `Finset`-indexed union theorem consumed by PT2.

## Formal blockers that remain visible

1. The current mathlib checkout does not provide the planar `SubharmonicOn`
   development used above. It does provide real/complex `circleAverage` for
   complete normed targets, but that cannot be used as an extended-real
   subharmonic definition without changing the mathematical domain.
2. A faithful implementation must settle the signed extended-real integral
   and its measurability/integrability interface; it cannot replace `⊥` by
   the totalized value of `Real.log 0`.
3. The source convention for “polar” must be compared with PT1/PT2’s q.e.
   exceptional sets before the predicate is exported.

These are concrete implementation tasks. Until they are discharged, PT3 is
documented as an external interface rather than represented by a degenerate
or unproved Lean proposition.
