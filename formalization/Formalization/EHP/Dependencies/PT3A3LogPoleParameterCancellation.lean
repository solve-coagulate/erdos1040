import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3LogPoleParameterCancellation

theorem cancel_circle_radius {c a : ℂ} {R : ℝ} {t₁ t₂ : ℝ}
    (hR : 0 < R)
    (h : c + (R : ℂ) * Complex.exp ((t₁ : ℂ) * Complex.I) =
      a ∧ c + (R : ℂ) * Complex.exp ((t₂ : ℂ) * Complex.I) = a) :
    Complex.exp ((t₁ : ℂ) * Complex.I) = Complex.exp ((t₂ : ℂ) * Complex.I) := by
  have hR0 : (R : ℂ) ≠ 0 := by
    exact_mod_cast (ne_of_gt hR)
  apply (mul_left_cancel₀ hR0)
  have hsub := congrArg (fun z : ℂ => z - c) (h.1.trans h.2.symm)
  simpa [sub_eq_iff_eq_add, add_comm, add_left_comm, add_assoc] using hsub

end Formalization.EHP.Dependencies.PT3A3LogPoleParameterCancellation
