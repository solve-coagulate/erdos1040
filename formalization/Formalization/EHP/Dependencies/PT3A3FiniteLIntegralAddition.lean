import Mathlib

open MeasureTheory
open scoped ENNReal

namespace PT3A3FiniteLIntegralAddition

theorem lintegral_add_lt_top
    {α : Type*} [MeasurableSpace α] {μ : Measure α}
    {p q : α → ℝ≥0∞}
    (hp : Measurable p) (hq : Measurable q)
    (hpfin : (∫⁻ x, p x ∂μ) < ∞) (hqfin : (∫⁻ x, q x ∂μ) < ∞) :
    (∫⁻ x, p x + q x ∂μ) < ∞ := by
  rw [MeasureTheory.lintegral_add_left hp q]
  exact (ENNReal.add_lt_top).2 ⟨hpfin, hqfin⟩

end PT3A3FiniteLIntegralAddition
