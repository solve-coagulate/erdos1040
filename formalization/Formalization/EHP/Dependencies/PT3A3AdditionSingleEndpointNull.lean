import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3AdditionSingleEndpointNull

open MeasureTheory
open scoped ENNReal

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

theorem finite_ae_of_eRealLIntegrable
    {α : Type*} [MeasurableSpace α]
    {u : α → EReal} {μ : Measure α}
    (hu : ERealLIntegrable u μ) :
    ∀ᵐ x ∂μ, u x ≠ (⊥ : EReal) ∧ u x ≠ (⊤ : EReal) := by
  filter_upwards [ae_lt_top hu.measurable hu.finite] with x hx
  exact eRealNorm_ne_top_iff.mp (ne_of_lt hx)

theorem endpoint_level_null
    {α : Type*} [MeasurableSpace α]
    {u : α → EReal} {μ : Measure α}
    (hu : ERealLIntegrable u μ) :
    μ {x | u x = (⊥ : EReal)} = 0 ∧ μ {x | u x = (⊤ : EReal)} = 0 := by
  have hfinite := finite_ae_of_eRealLIntegrable hu
  have hbot : ∀ᵐ x ∂μ, u x ≠ (⊥ : EReal) := hfinite.mono fun x hx => hx.1
  have htop : ∀ᵐ x ∂μ, u x ≠ (⊤ : EReal) := hfinite.mono fun x hx => hx.2
  constructor
  · simpa only [ae_iff, not_ne_iff] using hbot
  · simpa only [ae_iff, not_ne_iff] using htop

end Formalization.EHP.Dependencies.PT3A3AdditionSingleEndpointNull
