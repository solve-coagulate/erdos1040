/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

set_option linter.style.header false

/-!
# Formalization bootstrap

This module is only a mathlib-backed smoke test for the repository-local Lean
toolchain. It is not part of the capacity-one theorem.
-/

namespace Formalization

/-- A minimal mathlib-backed proof used to verify the local Lean setup. -/
theorem smokeTest (x : ℝ) : x + 0 = x := by
  ring

end Formalization
