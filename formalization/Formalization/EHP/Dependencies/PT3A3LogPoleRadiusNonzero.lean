import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3LogPoleRadiusNonzero

theorem ofReal_radius_ne_zero {R : ℝ} (hR : 0 < R) : (R : ℂ) ≠ 0 := by
  exact_mod_cast (ne_of_gt hR)

theorem radius_mul_injective {R : ℝ} (hR : 0 < R) {z w : ℂ}
    (h : (R : ℂ) * z = (R : ℂ) * w) : z = w := by
  exact mul_left_cancel₀ (ofReal_radius_ne_zero hR) h

end Formalization.EHP.Dependencies.PT3A3LogPoleRadiusNonzero
