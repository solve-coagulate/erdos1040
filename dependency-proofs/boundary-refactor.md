# Shared boundary refactor required by the dependency adapters

## Status

The local boundary implementation and adapter wiring are now directly
checked. The classical source obligations remain `needs-check`; this page
records the boundary rather than claiming that the source theorems have been
formalized.

The four package drafts are mathematically source-normalized, but several
shared formal boundary details must be repaired before PT1 or PT2 can honestly
be constructed. These are interface-design issues, not reasons to weaken the
capacity-one theorem.

## 1. Bind the exceptional set once

The current shape is morally:

```text
∃ N, isPolar N ∧ q.e.-identity outside N

and separately

∀ z outside Classical.choose(the-first-existential), integrability.
```

An adapter which obtains an exceptional set `N₀` from the source cannot assume
that `N₀` is definitionally equal to `Classical.choose(...)`. The source
theorem must either be strengthened to prove integrability for every valid
exceptional set, or the Lean boundary should expose the witness directly.

The preferred source shape is a single extended-real witness record:

```text
structure ExtendedQEPotentialWitness
    (isPolar : Set ℂ → Prop)
    (μ : Measure ℂ)
    (domain : Set ℂ)
    (extendedPotential : ℂ → EReal)
    (target : ℂ → EReal) where
  exceptional : Set ℂ
  exceptional_isPolar : isPolar exceptional
  extended_identity_off_exceptional :
    ∀ z ∈ domain \ exceptional,
      extendedPotential z = target z
  kernel_integrals_finite_off_exceptional :
   ∀ z ∈ domain \ exceptional,
     both positive and negative `logKernelE` integrals are finite
  atomless_off_exceptional :
    ∀ z ∈ domain \ exceptional, μ {z} = 0
```

The later theorem-facing `QEPotentialWitness` extends this source witness with
real-kernel integrability and the extended-real/Bochner conversion. Those
fields belong to the shared conversion layer, not to the classical PT1/PT2
source theorem:

```text
structure QEPotentialWitness extends ExtendedQEPotentialWitness where
  kernel_integrable_off_exceptional :
    ∀ z ∈ domain \ exceptional,
      Integrable (fun w => Real.log ‖z - w‖) μ
  real_potential_eq_extended_off_exceptional :
    ∀ z ∈ domain \ exceptional,
      extendedPotential z = (logPotential μ z : EReal)
```

PT1 should expose an `ExtendedQEPotentialWitness` for the filled-hull
equilibrium identity and one for the exterior Green identity if the latter
needs an exceptional set. PT2 should expose one extended-real witness per
exterior pole. The shared conversion layer can then build the real-valued
witnesses using the same explicit exceptional sets, and the finite-circle
stage can form their finite union.

If the current interface is retained temporarily, the exact source obligation
is stronger:

```text
for every N satisfying the q.e. existential, the integrability statement
holds outside N.
```

That is not the usual way the literature states the theorem and should not be
silently assumed.

## 2. Separate extended-real potential theory from the real implementation

The classical logarithmic kernel is `log ‖z-w‖`, with value `-∞` at `z=w`.
The current Lean definition is a real-valued Bochner integral of
`Real.log ‖z-w‖`. In Lean, `Real.log 0` is assigned a finite value for totality.
That totalization is useful for elementary finite-root calculations, but it is
not by itself a faithful definition of an extended-real logarithmic
potential.

The adapter design should therefore distinguish:

1. an extended-real logarithmic potential, valued in the signed extended reals
   (mathlib's `EReal` or an explicitly justified equivalent), for PT1/PT2
   q.e. statements;
2. a real-valued Bochner potential, used only after a theorem proves that the
   kernel is integrable and finite almost everywhere on the measure/domain in
   question.

The extended-real potential is now one shared foundational kernel used by both
PT1 and PT2, not a separate field inside each dependency. `PotentialKernel` is
an explicit `PUnit` marker only: it carries no arbitrary function or other
semantic data. The namespace-qualified operation
`PotentialKernel.extendedLogPotential` unfolds to the canonical
`RefactoredBoundary.extendedLogPotential`, which in turn uses the single local
definitions of `logKernelE` and `signedERealIntegral`. Thus the kernel itself
is not an external assumption and cannot conceal a replacement potential.

The conversion theorem needed by the main proof should have the shape:

```text
μ {z} = 0 →
  Integrable (fun w => Real.log ‖z - w‖) μ →
  extendedLogPotential μ z = (logPotential μ z : EReal).
```

The exact hypotheses must also rule out an atom at the singular point or
otherwise establish that the singularity is negligible for the measure. No
proof may use `Real.log 0 = 0` as a substitute for `-∞`.

The local positive/negative-part construction and its a.e. congruence theorem
are directly checked in `PotentialKernelConversion.lean.draft`. The
`ExtendedQEPotentialWitness` boundary now bundles atomlessness with the named
exceptional set, so the conversion constructor cannot silently receive a
null-singleton theorem attached to a different set. The remaining semantic
boundary is the conversion from that canonical extended-real definition to the
real Bochner potential under the stated integrability and non-atomicity
hypotheses. Until that conversion is incorporated into the source adapters,
the current compiled conditional theorem is best described as a theorem over
the explicit *real-valued interface* shown in the legacy Lean files. Its
mathematical interpretation as the classical logarithmic-potential theorem
remains conditional on this semantic adapter.

## 3. Make PT2 depend on the PT1 geometry

The current PT2 declaration has the shape

```text
harmonicMeasure : Set ℂ → ℂ → Measure ℂ

and later fields quantified over

∀ pt1 : CapacityGreen.PT1 isPolar, K, a, ...
```

The measure therefore does not depend on `pt1`, while the asserted domain,
Green function, and filled hull do. A source adapter would have to prove the
same harmonic measure and the same balayage identity for every possible PT1
implementation, including implementations with different capacity or hull
objects. That is a stronger statement than the classical theorem and is not a
harmless polymorphism.

The preferred boundary is to tie PT2 to one PT1 value and one selected PT3
package:

```text
structure PT2 (pt3 : PT3) (kernel : PotentialKernel)
    (pt1 : PT1 pt3.isPolar kernel) where
  harmonicMeasure : Set ℂ → ℂ → Measure ℂ
  ...
```

The PT2 fields then take `K`, compactness, capacity one, and the exterior pole
without repeating a free `pt1` argument. The external bundle becomes, in
order,

```text
pt1 : PT1 pt3.isPolar kernel
pt2 : PT2 pt3 kernel pt1
```

The refactored PT3 owns the shared `isPolar`, area-nullness, and finite-union
fields. An equivalent PT2 design is to make `harmonicMeasure` explicitly a
function of `pt1`; tying the structure to the selected PT1 is easier to audit
and prevents accidental cross-implementation use. The conditional theorem
remains conditional on one PT3/PT1/PT2 triple, but the interface now matches
the theorem actually supplied by potential theory.

The corresponding signature is now materialized and directly checked across
`RefactoredKernel.lean.draft`, `PT3Refactored.lean.draft`,
`PT1Refactored.lean.draft`, `PT2Refactored.lean.draft`,
`ENTRefactored.lean.draft`, and `ExternalBundle.lean.draft` under
`formalization/Formalization/EHP/Dependencies/`; `BoundaryRefactor.lean.draft`
is only their index. The split also makes the extended-real-to-real potential
conversion an explicit shared construction rather than an assumption hidden
inside PT1 or PT2. These checks validate the local wiring and types; they do
not prove the classical source contracts.

The same refactored sketch moves finite-polar-union closure into the PT3
package, alongside the shared polar predicate and area-nullness theorem. The
legacy PT2 record carries that closure field locally, but the final four-package
boundary should derive it from the selected PT3 value. This avoids treating a
PT3 theorem as a second, hidden PT2 input.

## 4. Remove duplicate legacy theorem bundles from the final path

`PotentialTheory.lean` currently contains a second `PotentialTheoryTheorems`
record and wrapper theorems which restate parts of PT1, PT2, PT3, and ENT. It
must not become a second external boundary. In particular:

- its PT3 theorem takes an `_pt3` argument but does not use it, so the shared
  polar predicate is supplied only by the surrounding type and is easy to
  misread;
- it repeats PT1/PT2 q.e. statements instead of consuming one named witness;
- it retains a norm-divergence ENT field which the active proof does not use.

The final import graph should expose the four package interfaces directly,
with `CapacityOneExternalInputs` in a small boundary module, and leave
`PotentialTheory.lean` either as a migration note or remove it after all
callers have moved. Any theorem in the final path should have exactly one
recorded source of PT1--PT3/ENT assumptions.

## Migration order

1. Keep the existing four-interface theorem unchanged as the historical
   compiled boundary.
2. Define the shared witness record in an isolated dependency-boundary module.
3. Rewrite PT1 and PT2 draft adapters against the witness record.
4. Tie PT2 to the selected PT1 geometry and update the external bundle.
5. Prove or import the extended-real-to-Bochner conversion and use the drafted
   `extendedWitness_to_realWitness` constructor.
6. Only then migrate the main proof's PT1/PT2 calls and rerun the full build.

This order preserves the already audited conditional theorem while making the
future unconditional dependency path strictly more faithful to the cited
potential theory.
