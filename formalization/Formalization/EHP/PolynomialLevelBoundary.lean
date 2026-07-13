/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib
import Formalization.EHP.RootPolynomial

set_option linter.style.header false

/-!
# Polynomial level-boundary zero area

This module records an optional strict/closed lemniscate boundary result used
by the legacy scaffold. The four-interface endgame uses the strict-sublevel
area-transfer theorem and the finite-root a.e. logarithmic identity instead,
so this module is not an external dependency of the target theorem.
-/

open MeasureTheory

namespace Formalization.EHP.PolynomialLevelBoundary

/-- The imported boundary facts required to identify strict and closed
lemniscates. These are kept as a named bundle so the final theorem cannot
silently depend on a global level-set oracle. -/
structure Theorems where
  /-- The unit level set of a finite-root polynomial has zero area. -/
  rootPolynomial_levelSet_area_zero :
    ∀ {n : ℕ} (roots : Fin (n + 1) → ℂ),
      volume {z : ℂ | ‖(rootPolynomial roots).eval z‖ = 1} = 0
  /-- Strict and closed unit lemniscates have the same planar volume. -/
  strictLemniscate_volume_eq_closedLemniscate_volume :
    ∀ {n : ℕ} (roots : Fin (n + 1) → ℂ),
      volume {z : ℂ | ‖(rootPolynomial roots).eval z‖ < 1} =
        volume {z : ℂ | ‖(rootPolynomial roots).eval z‖ ≤ 1}

end Formalization.EHP.PolynomialLevelBoundary
