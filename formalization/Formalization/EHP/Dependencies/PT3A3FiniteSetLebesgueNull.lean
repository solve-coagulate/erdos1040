import Mathlib

namespace PT3A3FiniteSetLebesgueNull

theorem finite_set_measure_zero {s : Set ℝ} (hs : s.Finite) :
    MeasureTheory.volume s = 0 := by
  exact hs.measure_zero MeasureTheory.volume

end PT3A3FiniteSetLebesgueNull
