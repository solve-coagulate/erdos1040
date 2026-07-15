import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3AdditionEndpointConstantTopLIntegral

open MeasureTheory
open scoped ENNReal

theorem lintegral_top_of_univ_ne_zero
    {α : Type*} [MeasurableSpace α] (ν : Measure α)
    (hν : ν Set.univ ≠ 0) :
    (∫⁻ _ : α, (⊤ : ℝ≥0∞) ∂ν) = ⊤ := by
  rw [MeasureTheory.lintegral_const]
  exact ENNReal.top_mul hν

end Formalization.EHP.Dependencies.PT3A3AdditionEndpointConstantTopLIntegral
