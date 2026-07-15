import Mathlib

open MeasureTheory
open scoped ENNReal

namespace Formalization.EHP.Dependencies.PT3A3AdditionPositivePartLIntegralMonoAE

theorem positive_part_lintegral_mono_ae
    {α : Type*} [MeasurableSpace α] {μ : Measure α}
    {p q : α → ℝ≥0∞}
    (hp : Measurable p) (hq : Measurable q)
    (h : p ≤ᵐ[μ] q) :
    ∫⁻ x, p x ∂μ ≤ ∫⁻ x, q x ∂μ := by
  exact MeasureTheory.lintegral_mono_ae h

end Formalization.EHP.Dependencies.PT3A3AdditionPositivePartLIntegralMonoAE
