import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3LogPoleParameterInjectivity

theorem injective_half_open {t₁ t₂ : ℝ} (hπ : 0 < Real.pi)
    (ht₁₀ : 0 ≤ t₁) (ht₁₂ : t₁ < 2 * Real.pi)
    (ht₂₀ : 0 ≤ t₂) (ht₂₂ : t₂ < 2 * Real.pi)
    (h : Complex.exp ((t₁ : ℂ) * Complex.I) =
      Complex.exp ((t₂ : ℂ) * Complex.I)) :
    t₁ = t₂ := by
  obtain ⟨n, hn⟩ := Complex.exp_eq_exp_iff_exists_int.mp h
  have him := congrArg Complex.im hn
  have hperiod : t₁ = t₂ + (n : ℝ) * (2 * Real.pi) := by
    simpa [Complex.mul_im, Complex.ofReal_im, Complex.ofReal_re] using him
  by_contra hne
  have hnne : n ≠ 0 := by
    intro hn0
    subst hn0
    exact hne (by simpa using hperiod)
  rcases lt_or_gt_of_ne (Ne.symm hnne) with hnpos | hnneg
  · have hnone : (1 : ℝ) ≤ (n : ℝ) := by
      exact_mod_cast (show (1 : ℤ) ≤ n by omega)
    have hlarge : 2 * Real.pi ≤ (n : ℝ) * (2 * Real.pi) := by
      nlinarith
    nlinarith
  · have hnnegone : (n : ℝ) ≤ -1 := by
      exact_mod_cast (show n ≤ (-1 : ℤ) by omega)
    have hsmall : (n : ℝ) * (2 * Real.pi) ≤ -2 * Real.pi := by
      nlinarith
    nlinarith

end Formalization.EHP.Dependencies.PT3A3LogPoleParameterInjectivity
