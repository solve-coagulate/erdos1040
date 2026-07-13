/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

set_option linter.style.header false

/-!
# Area transfer

The capacity-one proof transfers a small sublevel set from a limiting
logarithmic potential to an approximating polynomial potential. This file
begins with the measure-theoretic, pointwise part of that argument. The later
`L1` estimate for the deviation set is deliberately separate.
-/

open MeasureTheory

namespace Formalization.EHP

/-- A sublevel set of an approximating function is contained in the desired
sublevel set of the target function, up to a set where the two functions differ
by at least the chosen margin. -/
theorem sublevel_subset_union_deviation {α : Type*} (f g : α → ℝ) (a η : ℝ)
    : {x | g x ≤ a} ⊆ {x | f x ≤ a + η} ∪ {x | η ≤ |f x - g x|} := by
  intro x hx
  change g x ≤ a at hx
  by_cases hfx : f x ≤ a + η
  · exact Or.inl hfx
  · right
    have hlt : a + η < f x := lt_of_not_ge hfx
    have hdiff : η < f x - g x := by
      linarith
    exact (le_of_lt hdiff).trans (le_abs_self (f x - g x))

/-- The measure version of `sublevel_subset_union_deviation`. It isolates the
exceptional deviation set to be controlled later by a Chebyshev estimate. -/
theorem measure_sublevel_le_add_measure_deviation {α : Type*} [MeasurableSpace α]
    (μ : Measure α) (f g : α → ℝ) (a η : ℝ) :
    μ {x | g x ≤ a} ≤
      μ {x | f x ≤ a + η} + μ {x | η ≤ |f x - g x|} := by
  calc
    μ {x | g x ≤ a} ≤ μ ({x | f x ≤ a + η} ∪ {x | η ≤ |f x - g x|}) :=
      measure_mono (sublevel_subset_union_deviation f g a η)
    _ ≤ μ {x | f x ≤ a + η} + μ {x | η ≤ |f x - g x|} :=
      measure_union_le _ _

/-- Chebyshev's inequality for the deviation set occurring in area transfer.
The use of `Measure.real` matches the real-valued planar area in the final
application. -/
theorem measureReal_deviation_le_integral_div {α : Type*} [MeasurableSpace α]
    (μ : Measure α) (f g : α → ℝ) (η : ℝ) (hη : 0 < η)
    (hfg : Integrable (fun x ↦ f x - g x) μ) :
    μ.real {x | η ≤ |f x - g x|} ≤
      (∫ x, |f x - g x| ∂μ) / η := by
  have h_abs : Integrable (fun x ↦ |f x - g x|) μ := by
    simpa only [Real.norm_eq_abs] using hfg.norm
  have h_markov := mul_meas_ge_le_integral_of_nonneg
    (μ := μ) (f := fun x ↦ |f x - g x|)
    (ae_of_all _ fun x ↦ abs_nonneg (f x - g x)) h_abs η
  exact (le_div_iff₀ hη).2 (by simpa [mul_comm] using h_markov)

/-- The quantitative area-transfer estimate. Later, `μ` is planar volume
restricted to a bounded disk, `f` is a limiting potential, and `g` is an
approximating root potential. -/
theorem measureReal_sublevel_le_add_integral_div {α : Type*} [MeasurableSpace α]
    (μ : Measure α) [IsFiniteMeasure μ] (f g : α → ℝ) (a η : ℝ) (hη : 0 < η)
    (hfg : Integrable (fun x ↦ f x - g x) μ) :
    μ.real {x | g x ≤ a} ≤
      μ.real {x | f x ≤ a + η} + (∫ x, |f x - g x| ∂μ) / η := by
  calc
    μ.real {x | g x ≤ a} ≤
        μ.real ({x | f x ≤ a + η} ∪ {x | η ≤ |f x - g x|}) :=
      measureReal_mono (sublevel_subset_union_deviation f g a η)
    _ ≤ μ.real {x | f x ≤ a + η} + μ.real {x | η ≤ |f x - g x|} :=
      measureReal_union_le _ _
    _ ≤ μ.real {x | f x ≤ a + η} + (∫ x, |f x - g x| ∂μ) / η :=
      add_le_add_right (measureReal_deviation_le_integral_div μ f g η hη hfg) _

/-- Strict sublevel sets admit the same area-transfer estimate. This variant
is used by the capacity-one endgame so the final theorem does not need an
additional imported strict/closed level-boundary theorem. -/
theorem strict_sublevel_subset_union_deviation {α : Type*}
    (f g : α → ℝ) (a η : ℝ) (hη : 0 < η) :
    {x | g x < a} ⊆ {x | f x < a + η} ∪ {x | η ≤ |f x - g x|} := by
  intro x hx
  change g x < a at hx
  by_cases hfx : f x < a + η
  · exact Or.inl hfx
  · right
    have hge : a + η ≤ f x := le_of_not_gt hfx
    have hdiff : η < f x - g x := by
      linarith
    exact (le_of_lt hdiff).trans (le_abs_self (f x - g x))

/-- Quantitative strict-sublevel area transfer. -/
theorem measureReal_strict_sublevel_le_add_integral_div
    {α : Type*} [MeasurableSpace α]
    (μ : Measure α) [IsFiniteMeasure μ] (f g : α → ℝ) (a η : ℝ)
    (hη : 0 < η)
    (hfg : Integrable (fun x ↦ f x - g x) μ) :
    μ.real {x | g x < a} ≤
      μ.real {x | f x < a + η} + (∫ x, |f x - g x| ∂μ) / η := by
  calc
    μ.real {x | g x < a} ≤
        μ.real ({x | f x < a + η} ∪ {x | η ≤ |f x - g x|}) :=
      measureReal_mono (strict_sublevel_subset_union_deviation f g a η hη)
    _ ≤ μ.real {x | f x < a + η} + μ.real {x | η ≤ |f x - g x|} :=
      measureReal_union_le _ _
    _ ≤ μ.real {x | f x < a + η} +
        (∫ x, |f x - g x| ∂μ) / η :=
      add_le_add_right
        (measureReal_deviation_le_integral_div μ f g η hη hfg) _

end Formalization.EHP
