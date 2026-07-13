/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

set_option linter.style.header false

open MeasureTheory

/-!
# Polynomials from finite root families

This is the algebraic counterpart to `EmpiricalRoots`: finite root families
retain their multiplicities and determine monic complex polynomials.
-/

namespace Formalization.EHP

/-- The monic polynomial whose roots are the supplied finite family, with
multiplicity. -/
noncomputable def rootPolynomial {n : ℕ} (roots : Fin n → ℂ) : Polynomial ℂ :=
  ∏ i, (Polynomial.X - Polynomial.C (roots i))

/-- The polynomial obtained from a finite root family is monic. -/
theorem rootPolynomial_monic {n : ℕ} (roots : Fin n → ℂ) :
    (rootPolynomial roots).Monic := by
  simpa [rootPolynomial] using
    (Polynomial.monic_prod_X_sub_C roots (Finset.univ : Finset (Fin n)))

/-- Evaluating the root polynomial gives the corresponding product of linear
factors. -/
theorem eval_rootPolynomial {n : ℕ} (roots : Fin n → ℂ) (z : ℂ) :
    (rootPolynomial roots).eval z = ∏ i, (z - roots i) := by
  simp only [rootPolynomial, Polynomial.eval_prod, Polynomial.eval_sub,
    Polynomial.eval_X, Polynomial.eval_C]

/-- Away from every root, the log norm of the root polynomial is the sum of
the log norms of its linear factors. The later a.e. version excludes the finite
root set using its zero planar volume. -/
theorem log_norm_eval_rootPolynomial {n : ℕ} (roots : Fin n → ℂ) (z : ℂ)
    (hz : ∀ i, z ≠ roots i) :
    Real.log ‖(rootPolynomial roots).eval z‖ =
      ∑ i, Real.log ‖z - roots i‖ := by
  rw [eval_rootPolynomial, norm_prod]
  rw [Real.log_prod]
  intro i _
  exact norm_ne_zero_iff.mpr (sub_ne_zero.mpr (hz i))

/-- The log-product identity holds almost everywhere for planar volume: its
only possible failures are the finitely many roots. -/
theorem ae_log_norm_eval_rootPolynomial {n : ℕ} (roots : Fin n → ℂ) :
    (fun z : ℂ ↦ Real.log ‖(rootPolynomial roots).eval z‖) =ᵐ[volume]
      (fun z ↦ ∑ i, Real.log ‖z - roots i‖) := by
  have h_range_zero : volume (Set.range roots) = 0 :=
    (Set.finite_range roots).measure_zero volume
  have h_ae : ∀ᵐ z ∂volume, z ∉ Set.range roots := by
    apply ae_iff.2
    simpa only [Set.mem_setOf_eq, not_not, Set.setOf_mem_eq] using h_range_zero
  filter_upwards [h_ae] with z hz
  apply log_norm_eval_rootPolynomial roots z
  intro i hzi
  exact hz ⟨i, hzi.symm⟩

/-- The strict unit sublevel set agrees almost everywhere with the strict
negative logarithmic sublevel set. The only discarded points are the finite
root set, where the real-valued Lean convention for `Real.log 0` is not the
mathematical extended-real convention. -/
theorem ae_unit_sublevel_iff_log_sublevel {n : ℕ}
    (roots : Fin n → ℂ) :
    {z : ℂ | ‖(rootPolynomial roots).eval z‖ < 1} =ᵐ[volume]
      {z : ℂ | Real.log ‖(rootPolynomial roots).eval z‖ < 0} := by
  have h_range_zero : volume (Set.range roots) = 0 :=
    (Set.finite_range roots).measure_zero volume
  have h_ae : ∀ᵐ z ∂volume, z ∉ Set.range roots := by
    apply ae_iff.2
    simpa only [Set.mem_setOf_eq, not_not, Set.setOf_mem_eq] using h_range_zero
  filter_upwards [h_ae] with z hz
  have hne_root : ∀ i, z ≠ roots i := by
    intro i hzi
    exact hz ⟨i, hzi.symm⟩
  have hne_eval : (rootPolynomial roots).eval z ≠ 0 := by
    rw [eval_rootPolynomial]
    exact Finset.prod_ne_zero_iff.mpr
      (fun i _hi => sub_ne_zero.mpr (hne_root i))
  have hnorm : 0 < ‖(rootPolynomial roots).eval z‖ :=
    norm_pos_iff.mpr hne_eval
  exact propext (Real.log_neg_iff hnorm).symm

end Formalization.EHP
