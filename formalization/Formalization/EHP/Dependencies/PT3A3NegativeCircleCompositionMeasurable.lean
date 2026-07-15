import Mathlib

open scoped ENNReal

namespace Formalization.EHP.Dependencies.PT3A3NegativeCircleCompositionMeasurable

theorem measurable_comp_circle {f : ℂ → ℝ≥0∞} (hf : Measurable f) (c : ℂ) :
    Measurable (fun p : ℝ × ℝ => f (c + (p.1 : ℂ) * Complex.exp ((p.2 : ℂ) * Complex.I))) := by
  apply hf.comp
  fun_prop

end Formalization.EHP.Dependencies.PT3A3NegativeCircleCompositionMeasurable
