import Mathlib

open MeasureTheory
open scoped ENNReal

namespace Formalization.EHP.Dependencies.PT3A3ERealIntegrabilityEndpointEquivalence

noncomputable def eRealNorm (x : EReal) : ℝ≥0∞ :=
  if x = ⊥ ∨ x = ⊤ then ⊤ else ENNReal.ofReal |x.toReal|

structure ERealLIntegrable {α : Type*} [MeasurableSpace α]
    (u : α → EReal) (μ : Measure α) where
  measurable : Measurable (fun x ↦ eRealNorm (u x))
  finite : (∫⁻ x, eRealNorm (u x) ∂μ) ≠ ∞

theorem eRealNorm_ne_top_iff {x : EReal} :
    eRealNorm x ≠ (⊤ : ℝ≥0∞) ↔ x ≠ (⊥ : EReal) ∧ x ≠ (⊤ : EReal) := by
  by_cases hbot : x = (⊥ : EReal) <;> by_cases htop : x = (⊤ : EReal) <;>
    simp [eRealNorm, hbot, htop]

theorem finite_norm_ae_of_eRealLIntegrable
    {α : Type*} [MeasurableSpace α]
    {u : α → EReal} {μ : Measure α}
    (hu : ERealLIntegrable u μ) :
    ∀ᵐ x ∂μ, eRealNorm (u x) < (⊤ : ℝ≥0∞) := by
  exact ae_lt_top hu.measurable hu.finite

theorem finite_ae_of_eRealLIntegrable
    {α : Type*} [MeasurableSpace α]
    {u : α → EReal} {μ : Measure α}
    (hu : ERealLIntegrable u μ) :
    ∀ᵐ x ∂μ, u x ≠ (⊥ : EReal) ∧ u x ≠ (⊤ : EReal) := by
  filter_upwards [finite_norm_ae_of_eRealLIntegrable hu] with x hx
  exact eRealNorm_ne_top_iff.mp (ne_of_lt hx)

end Formalization.EHP.Dependencies.PT3A3ERealIntegrabilityEndpointEquivalence
