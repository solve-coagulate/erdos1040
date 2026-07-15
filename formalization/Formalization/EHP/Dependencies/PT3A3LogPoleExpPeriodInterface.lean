import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3LogPoleExpPeriodInterface

theorem exists_int_period {t₁ t₂ : ℝ}
    (h : Complex.exp ((t₁ : ℂ) * Complex.I) =
      Complex.exp ((t₂ : ℂ) * Complex.I)) :
    ∃ n : ℤ, t₁ = t₂ + (n : ℝ) * (2 * Real.pi) := by
  obtain ⟨n, hn⟩ := Complex.exp_eq_exp_iff_exists_int.mp h
  refine ⟨n, ?_⟩
  have him := congrArg Complex.im hn
  simpa [Complex.mul_im, Complex.ofReal_im, Complex.ofReal_re] using him

end Formalization.EHP.Dependencies.PT3A3LogPoleExpPeriodInterface
