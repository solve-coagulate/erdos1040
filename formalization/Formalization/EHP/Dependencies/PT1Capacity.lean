/-
PT1 capacity staging package.

This module separates logarithmic-capacity invariance from the elementary
filled-hull topology and from equilibrium/Green theory. The source-facing
  facts are split into the two classical reductions used by the proof:
capacity is unchanged by replacing a compact set by the outer boundary
`frontier (exterior E)`, and filling a compact set does not change its
selected exterior component. The resulting filled-hull invariance theorem is
proved locally below; no capacity function is manufactured here.
-/

import Mathlib
import Formalization.EHP.Dependencies.PT1Geometry

namespace Formalization.EHP.Dependencies.PT1Capacity

structure Source (geometry : PT1Geometry.Source) where
  capacity : Set ℂ → ℝ
  capacity_eq_outerBoundary :
    ∀ E : Set ℂ, IsCompact E →
      capacity (frontier (geometry.exterior E)) = capacity E

theorem Source.capacity_filledHull
    (source : Source geometry) (K : Set ℂ) (hK : IsCompact K) :
    source.capacity (geometry.filledHull K) = source.capacity K := by
  calc
    source.capacity (geometry.filledHull K) =
        source.capacity (frontier (geometry.exterior (geometry.filledHull K))) := by
      exact (source.capacity_eq_outerBoundary (geometry.filledHull K)
        (PT1Geometry.filledHull_isCompact geometry K hK)).symm
    _ = source.capacity (frontier (geometry.exterior K)) := by
      rw [geometry.exterior_filledHull_eq K hK]
    _ = source.capacity K := source.capacity_eq_outerBoundary K hK

theorem Source.capacity_filledHull_eq_one
    (source : Source geometry) (K : Set ℂ)
    (hK : IsCompact K) (hcap : source.capacity K = 1) :
    source.capacity (geometry.filledHull K) = 1 := by
  rw [source.capacity_filledHull K hK]
  exact hcap

end Formalization.EHP.Dependencies.PT1Capacity
