import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3NegativeCircleProductMeasurableSpace

theorem measurable_circle_param :
    Measurable (fun p : ℝ × ℝ => (p.1 : ℂ) + (p.2 : ℂ) * Complex.I) := by
  fun_prop

theorem measurable_circle_exp_param (c : ℂ) :
    Measurable (fun p : ℝ × ℝ =>
      c + (p.1 : ℂ) * Complex.exp ((p.2 : ℂ) * Complex.I)) := by
  fun_prop

end Formalization.EHP.Dependencies.PT3A3NegativeCircleProductMeasurableSpace
