import Formalization.EHP.Dependencies.ERealFiniteAE
import Mathlib

open scoped ENNReal

namespace PT3A3ENormMeasurable

open Formalization.EHP.Dependencies.ERealFiniteAE

theorem measurable_eRealNorm :
    Measurable eRealNorm := by
  let s : Set EReal := {(⊥ : EReal), (⊤ : EReal)}
  have hs : MeasurableSet s := by
    simpa [s, Set.mem_insert_iff, Set.mem_singleton_iff, or_comm] using
      (MeasurableSet.union (measurableSet_singleton (⊥ : EReal))
        (measurableSet_singleton (⊤ : EReal)))
  have htop : Measurable (fun _ : EReal => (⊤ : ℝ≥0∞)) := measurable_const
  have hbranch : Measurable (fun x : EReal => ENNReal.ofReal |x.toReal|) := by
    exact measurable_ereal_toReal.abs.ennreal_ofReal
  have hpw : Measurable (s.piecewise (fun _ : EReal => (⊤ : ℝ≥0∞))
      (fun x : EReal => ENNReal.ofReal |x.toReal|)) :=
    Measurable.piecewise hs htop hbranch
  have heq : eRealNorm = s.piecewise (fun _ : EReal => (⊤ : ℝ≥0∞))
      (fun x : EReal => ENNReal.ofReal |x.toReal|) := by
    funext x
    by_cases hx : x = (⊥ : EReal) ∨ x = (⊤ : EReal)
    · have hxs : x ∈ s := by
        simpa [s, Set.mem_insert_iff, Set.mem_singleton_iff] using hx
      simp [eRealNorm, Set.piecewise, hxs, hx]
    · have hxs : x ∉ s := by
        intro hmem
        apply hx
        simpa [s, Set.mem_insert_iff, Set.mem_singleton_iff] using hmem
      simp [eRealNorm, Set.piecewise, hxs, hx]
  rw [heq]
  exact hpw

end PT3A3ENormMeasurable
