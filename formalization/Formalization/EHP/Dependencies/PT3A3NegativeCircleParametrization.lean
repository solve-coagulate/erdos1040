import Mathlib

namespace PT3A3NegativeCircleParametrization

theorem continuous_circle_param (c : ℂ) :
    Continuous (fun p : ℝ × ℝ => c + (p.1 : ℂ) * Complex.exp (p.2 * Complex.I)) := by
  fun_prop

theorem measurable_circle_param (c : ℂ) :
    Measurable (fun p : ℝ × ℝ => c + (p.1 : ℂ) * Complex.exp (p.2 * Complex.I)) := by
  exact (continuous_circle_param c).measurable

end PT3A3NegativeCircleParametrization
