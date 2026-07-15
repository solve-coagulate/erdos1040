import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3LogPolePeriodCancellation

theorem period_integer_eq_zero {a b p : ℝ} {n : ℤ}
    (hp : 0 < p) (hlo : -2 * p < a - b) (hhi : a - b < 2 * p)
    (hperiod : a - b = (n : ℝ) * (2 * p)) : n = 0 := by
  by_contra hn
  rcases lt_or_gt_of_ne hn with hnneg | hnpos
  · have hnneg' : (n : ℝ) < 0 := by exact_mod_cast hnneg
    have hnneg_le : (n : ℝ) ≤ -1 := by
      have : n ≤ -1 := by omega
      exact_mod_cast this
    have hmul : (n : ℝ) * (2 * p) ≤ -2 * p := by
      calc
        (n : ℝ) * (2 * p) ≤ (-1 : ℝ) * (2 * p) :=
          mul_le_mul_of_nonneg_right hnneg_le (by linarith)
        _ = -2 * p := by ring
    nlinarith [hperiod]
  · have hnpos' : (0 : ℝ) < n := by exact_mod_cast hnpos
    have hnpos_ge : (1 : ℝ) ≤ n := by
      have : (1 : ℤ) ≤ n := by omega
      exact_mod_cast this
    have hmul : 2 * p ≤ (n : ℝ) * (2 * p) := by
      calc
        2 * p = (1 : ℝ) * (2 * p) := by ring
        _ ≤ (n : ℝ) * (2 * p) :=
          mul_le_mul_of_nonneg_right hnpos_ge (by linarith)
    nlinarith [hperiod]

end Formalization.EHP.Dependencies.PT3A3LogPolePeriodCancellation
