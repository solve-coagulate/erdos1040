/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1CauchyReciprocalPositiveContinuity

/-- The reciprocal of a continuous real-valued function is continuous at a
point where its value is positive. -/
theorem continuousAt_reciprocal_of_pos {α : Type*} [TopologicalSpace α]
    {g : α → ℝ} {x : α} (hg : ContinuousAt g x) (hx : 0 < g x) :
    ContinuousAt (fun y ↦ 1 / g y) x := by
  have h :=
    (continuousAt_const : ContinuousAt (fun _ : α ↦ (1 : ℝ)) x).div hg
      (ne_of_gt hx)
  convert h using 1
  ext y
  simp [one_div]

end Formalization.EHP.Dependencies.A1CauchyReciprocalPositiveContinuity
