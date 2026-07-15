import Mathlib.Data.EReal.Basic

namespace Formalization.EHP.Dependencies.PT3A3FiniteERealThresholds

theorem coe_toReal_of_ne_bot_of_ne_top {x : EReal}
    (hbot : x ≠ (⊥ : EReal)) (htop : x ≠ (⊤ : EReal)) :
    ((x.toReal : ℝ) : EReal) = x := by
  exact EReal.coe_toReal htop hbot

theorem exists_strict_sum_margin {a b c : ℝ} (h : a + b < c) :
    ∃ r s : ℝ, a < r ∧ b < s ∧ r + s < c := by
  refine ⟨a + (c - a - b) / 3, b + (c - a - b) / 3, ?_, ?_, ?_⟩ <;> linarith

theorem exists_thresholds {x y b : EReal}
    (hxbot : x ≠ (⊥ : EReal)) (hxtop : x ≠ (⊤ : EReal))
    (hybot : y ≠ (⊥ : EReal)) (hytop : y ≠ (⊤ : EReal))
    (hbbot : b ≠ (⊥ : EReal)) (hbtop : b ≠ (⊤ : EReal))
    (h : x.toReal + y.toReal < b.toReal) :
    ∃ r s : ℝ, x < (r : EReal) ∧ y < (s : EReal) ∧
      (r : EReal) + (s : EReal) < b := by
  obtain ⟨r, s, hxr, hyr, hrs⟩ :=
    exists_strict_sum_margin h
  refine ⟨r, s, ?_, ?_, ?_⟩
  · rw [← coe_toReal_of_ne_bot_of_ne_top hxbot hxtop]
    exact_mod_cast hxr
  · rw [← coe_toReal_of_ne_bot_of_ne_top hybot hytop]
    exact_mod_cast hyr
  · rw [← coe_toReal_of_ne_bot_of_ne_top hbbot hbtop]
    rw [← EReal.coe_add]
    exact_mod_cast hrs

end Formalization.EHP.Dependencies.PT3A3FiniteERealThresholds
