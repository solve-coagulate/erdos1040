/-
Staging shared refactored-boundary module.

This is the canonical home of the shared extended-real potential handle and
the named q.e. witness. It is intentionally separate from PT1, PT2, PT3, and
ENT, and remains outside the Lake graph while the source semantics and final
adapters are being discharged.
-/

import Mathlib
import Formalization.EHP.LogPotential

open MeasureTheory

namespace Formalization.EHP.Dependencies.RefactoredBoundary

/- The kernel is canonical, not an arbitrary external function.  The signed
   EReal integral is defined here once; its congruence and real-coercion
   theorems are proved in `PotentialKernelConversion.lean.draft`. -/
noncomputable def logKernelE (z w : ℂ) : EReal :=
  if w = z then ⊥ else (Real.log ‖z - w‖ : EReal)

noncomputable def signedERealIntegral {α : Type*} [MeasurableSpace α]
    (f : α → EReal) (μ : Measure α) : EReal :=
  ((∫⁻ w, (f w).toENNReal ∂μ : EReal) -
    (∫⁻ w, (-f w).toENNReal ∂μ : EReal))

noncomputable def extendedLogPotential (μ : Measure ℂ) (z : ℂ) : EReal :=
  signedERealIntegral (logKernelE z) μ

def logKernelFinite (μ : Measure ℂ) (z : ℂ) : Prop :=
  (∫⁻ w, (logKernelE z w).toENNReal ∂μ) ≠ ⊤ ∧
    (∫⁻ w, (-(logKernelE z w)).toENNReal ∂μ) ≠ ⊤

/- `PUnit` carries no semantic data: this marker remains in the type of PT1
   and PT2 so their shared-kernel dependency is visible in signatures, while
   `PotentialKernel.extendedLogPotential` below always denotes the canonical
   logarithmic potential. -/
abbrev PotentialKernel := PUnit

namespace PotentialKernel

noncomputable def extendedLogPotential
    (_kernel : PotentialKernel) (μ : Measure ℂ) (z : ℂ) : EReal :=
  RefactoredBoundary.extendedLogPotential μ z

end PotentialKernel

structure ExtendedQEPotentialWitness
    (isPolar : Set ℂ → Prop)
    (μ : Measure ℂ)
    (domain : Set ℂ)
    (extendedPotential : ℂ → EReal)
    (target : ℂ → EReal) where
  exceptional : Set ℂ
  exceptional_isPolar : isPolar exceptional
  extended_identity_off_exceptional :
    ∀ z : ℂ, z ∈ domain \ exceptional →
      extendedPotential z = target z
  kernel_integrals_finite_off_exceptional :
    ∀ z : ℂ, z ∈ domain \ exceptional →
      logKernelFinite μ z
  atomless_off_exceptional :
    ∀ z : ℂ, z ∈ domain \ exceptional →
      μ {z} = 0

structure QEPotentialWitness
    (isPolar : Set ℂ → Prop)
    (μ : Measure ℂ)
    (domain : Set ℂ)
    (extendedPotential : ℂ → EReal)
    (target : ℂ → EReal) where
  exceptional : Set ℂ
  exceptional_isPolar : isPolar exceptional
  extended_identity_off_exceptional :
    ∀ z : ℂ, z ∈ domain \ exceptional →
      extendedPotential z = target z
  kernel_integrable_off_exceptional :
    ∀ z : ℂ, z ∈ domain \ exceptional →
      Integrable (fun w : ℂ ↦ Real.log ‖z - w‖) μ
  real_potential_eq_extended_off_exceptional :
    ∀ z : ℂ, z ∈ domain \ exceptional →
      extendedPotential z = (logPotential μ z : EReal)

end Formalization.EHP.Dependencies.RefactoredBoundary
