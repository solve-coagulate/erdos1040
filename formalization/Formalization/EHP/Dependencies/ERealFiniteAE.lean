/-
Generic extended-real finite-a.e. consequence.

This module contains no subharmonic facts. It isolates the measure-theoretic
step needed by PT3: an extended-real norm which is infinite at either endpoint
cannot have finite nonnegative integral on a set of positive measure.
-/

import Mathlib

open MeasureTheory
open scoped ENNReal

namespace Formalization.EHP.Dependencies.ERealFiniteAE

noncomputable def eRealNorm (x : EReal) : ℝ≥0∞ :=
  if x = ⊥ ∨ x = ⊤ then ⊤ else ENNReal.ofReal |x.toReal|

structure ERealLIntegrable {α : Type*} [MeasurableSpace α]
    (u : α → EReal) (μ : Measure α) where
  measurable : Measurable (fun x ↦ eRealNorm (u x))
  finite : (∫⁻ x, eRealNorm (u x) ∂μ) ≠ ∞

theorem finite_ae_of_eRealLIntegrable
    {α : Type*} [MeasurableSpace α]
    {u : α → EReal} {μ : Measure α}
    (hu : ERealLIntegrable u μ) :
    ∀ᵐ x ∂μ, u x ≠ ⊥ ∧ u x ≠ ⊤ := by
  have hlt : ∀ᵐ x ∂μ, eRealNorm (u x) < ∞ :=
    ae_lt_top hu.measurable hu.finite
  filter_upwards [hlt] with x hx
  have hne : ¬ (u x = ⊥ ∨ u x = ⊤) := by
    intro hbad
    simp [eRealNorm, hbad] at hx
  exact ⟨fun hbot ↦ hne (Or.inl hbot), fun htop ↦ hne (Or.inr htop)⟩

end Formalization.EHP.Dependencies.ERealFiniteAE
