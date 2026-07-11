/-
This file is intentionally ill-typed. It is outside the `Formalization` Lean
library and must never be imported by the normal build. The smoke-test script
uses it to verify that compiler failures are reported as failures.
-/
import Formalization.Basic

example : False := by
  exact True.intro
