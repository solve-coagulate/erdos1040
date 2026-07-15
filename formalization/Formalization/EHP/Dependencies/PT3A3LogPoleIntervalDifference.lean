import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3LogPoleIntervalDifference

theorem strict_sub_bounds {a b : ℝ} {p : ℝ}
    (hp : 0 < p) (ha0 : 0 ≤ a) (haP : a < 2 * p)
    (hb0 : 0 ≤ b) (hbP : b < 2 * p) :
    -2 * p < a - b ∧ a - b < 2 * p := by
  constructor <;> linarith

end Formalization.EHP.Dependencies.PT3A3LogPoleIntervalDifference
