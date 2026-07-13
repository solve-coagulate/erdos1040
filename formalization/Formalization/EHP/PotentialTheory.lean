/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Formalization.EHP.CapacityGreen
import Formalization.EHP.EntireSeparator
import Formalization.EHP.ExternalInputs
import Formalization.EHP.GreenBalayage
import Formalization.EHP.LogPotential

open MeasureTheory
open Filter

set_option linter.style.header false

/-!
# Potential-theory placeholder theorems

This module exposes the four remaining classical inputs as explicit theorem
wrappers around the boundary structures. The point is to give the full proof a
named theorem surface to depend on while the actual analytic proofs or imports
are still being added.
-/

namespace Formalization.EHP.PotentialTheory

/-- The theorem bundle that records the exact statements the remaining
potential-theory inputs must satisfy. This is the implementation-facing layer
that can later be filled by proofs or verified imports. -/
structure PotentialTheoryTheorems (isPolar : Set ℂ → Prop) where
  /-- PT1 theorem statement. -/
  pt1_equilibriumPotential_qe :
    ∀ (pt1 : CapacityGreen.PT1 isPolar) (K : Set ℂ) (hK : IsCompact K)
      (hcap : pt1.capacity K = 1),
      ∃ N : Set ℂ, isPolar N ∧
        ∀ z : ℂ, z ∈ K \ N → logPotential (pt1.equilibriumMeasure K) z = 0
  /-- PT1 q.e. statement on the filled hull. -/
  pt1_equilibriumPotential_filledHull_qe :
    ∀ (pt1 : CapacityGreen.PT1 isPolar) (K : Set ℂ) (hK : IsCompact K)
      (hcap : pt1.capacity K = 1),
      ∃ N : Set ℂ, isPolar N ∧
        ∀ z : ℂ, z ∈ pt1.filledHull K \ N →
          logPotential (pt1.equilibriumMeasure K) z = 0
  /-- PT1 support statement. -/
  pt1_equilibriumMeasure_supportedOnK :
    ∀ (pt1 : CapacityGreen.PT1 isPolar) (K : Set ℂ) (hK : IsCompact K)
      (hcap : pt1.capacity K = 1),
      pt1.equilibriumMeasure K Kᶜ = 0
  /-- PT1 theorem statement: equality with the Green function. -/
  pt1_equilibriumPotential_eq_green :
    ∀ (pt1 : CapacityGreen.PT1 isPolar) (K : Set ℂ) (hK : IsCompact K)
      (hcap : pt1.capacity K = 1) (z : ℂ),
      z ∈ pt1.greenDomain K →
        logPotential (pt1.equilibriumMeasure K) z = pt1.greenFunction K z
  /-- PT2 theorem statement. -/
  pt2_balayagePotential_qe :
    ∀ (pt2 : GreenBalayage.PT2 isPolar) (pt1 : CapacityGreen.PT1 isPolar) (K : Set ℂ)
      (hK : IsCompact K) (hcap : pt1.capacity K = 1) (a : ℂ)
      (ha : a ∉ pt1.filledHull K),
      ∃ N : Set ℂ, isPolar N ∧
        ∀ z : ℂ, z ∈ pt1.filledHull K \ N →
          logPotential (pt2.harmonicMeasure K a) z =
            Real.log ‖z - a‖ - pt1.greenFunction K a
  /-- PT3 theorem statement. -/
  pt3_polarSets_have_area_zero :
    ∀ (_pt3 : ExternalInputs.PT3) (S : Set ℂ), isPolar S → volume S = 0
  /-- ENT theorem statement: the separator is entire. -/
  ent_isEntire :
    ∀ (ent : EntireSeparator.ENT), Differentiable ℂ ent.E
  /-- ENT theorem statement: real-valued on the real axis. -/
  ent_realOnReal :
    ∀ (ent : EntireSeparator.ENT) (x : ℝ), Complex.im (ent.E x) = 0
  /-- ENT theorem statement: bounded on the strip used in the proof. -/
  ent_boundedOnStrip :
    ∀ (ent : EntireSeparator.ENT) (z : ℂ),
      0 < z.re → Real.pi / 2 ≤ |z.im| → ‖ent.E z‖ ≤ ent.stripBound
  /-- ENT theorem statement: divergence along the positive real axis. -/
  ent_tendsToInfinity :
    ∀ (ent : EntireSeparator.ENT),
      Filter.Tendsto (fun x : ℝ ↦ ‖ent.E x‖) Filter.atTop Filter.atTop
  /-- ENT theorem statement: positive real-axis divergence. -/
  ent_re_tendsToInfinity :
    ∀ (ent : EntireSeparator.ENT),
      Filter.Tendsto (fun x : ℝ ↦ (ent.E x).re) Filter.atTop Filter.atTop

/-- The bundle of potential-theory theorem wrappers used by the endgame. -/
structure PotentialTheoryInputs where
  /-- PT3 wrapper. -/
  pt3 : ExternalInputs.PT3
  /-- PT1 wrapper, using the PT3 polar predicate. -/
  pt1 : CapacityGreen.PT1 pt3.isPolar
  /-- PT2 wrapper, using the PT3 polar predicate. -/
  pt2 : GreenBalayage.PT2 pt3.isPolar
  /-- ENT wrapper. -/
  ent : EntireSeparator.ENT
  /-- The theorem bundle for these inputs. -/
  theorems : PotentialTheoryTheorems pt3.isPolar

/-- Bundle-level accessor for PT1. -/
theorem PotentialTheoryInputs.pt1_equilibriumPotential_eq_green
    (inputs : PotentialTheoryInputs) (K : Set ℂ) (z : ℂ)
    (hK : IsCompact K) (hcap : inputs.pt1.capacity K = 1)
    (hz : z ∈ inputs.pt1.greenDomain K) :
    logPotential (inputs.pt1.equilibriumMeasure K) z = inputs.pt1.greenFunction K z :=
  inputs.theorems.pt1_equilibriumPotential_eq_green inputs.pt1 K hK hcap z hz

/-- Bundle-level accessor for the PT1 q.e. statement. -/
theorem PotentialTheoryInputs.pt1_equilibriumPotential_qe
    (inputs : PotentialTheoryInputs) (K : Set ℂ) (hK : IsCompact K)
    (hcap : inputs.pt1.capacity K = 1) :
    ∃ N : Set ℂ, inputs.pt3.isPolar N ∧
      ∀ z : ℂ, z ∈ K \ N → logPotential (inputs.pt1.equilibriumMeasure K) z = 0 :=
  inputs.theorems.pt1_equilibriumPotential_qe inputs.pt1 K hK hcap

theorem PotentialTheoryInputs.pt1_equilibriumPotential_filledHull_qe
    (inputs : PotentialTheoryInputs) (K : Set ℂ) (hK : IsCompact K)
    (hcap : inputs.pt1.capacity K = 1) :
    ∃ N : Set ℂ, inputs.pt3.isPolar N ∧
      ∀ z : ℂ, z ∈ inputs.pt1.filledHull K \ N →
        logPotential (inputs.pt1.equilibriumMeasure K) z = 0 :=
  inputs.theorems.pt1_equilibriumPotential_filledHull_qe inputs.pt1 K hK hcap

theorem PotentialTheoryInputs.pt1_equilibriumMeasure_supportedOnK
    (inputs : PotentialTheoryInputs) (K : Set ℂ) (hK : IsCompact K)
    (hcap : inputs.pt1.capacity K = 1) :
    inputs.pt1.equilibriumMeasure K Kᶜ = 0 :=
  inputs.theorems.pt1_equilibriumMeasure_supportedOnK inputs.pt1 K hK hcap

/-- Bundle-level accessor for the PT2 q.e. statement. -/
theorem PotentialTheoryInputs.pt2_balayagePotential_qe
    (inputs : PotentialTheoryInputs) (K : Set ℂ) (hK : IsCompact K)
    (hcap : inputs.pt1.capacity K = 1) (a : ℂ)
    (ha : a ∉ inputs.pt1.filledHull K) :
    ∃ N : Set ℂ, inputs.pt3.isPolar N ∧
      ∀ z : ℂ, z ∈ inputs.pt1.filledHull K \ N →
        logPotential (inputs.pt2.harmonicMeasure K a) z =
          Real.log ‖z - a‖ - inputs.pt1.greenFunction K a :=
  inputs.theorems.pt2_balayagePotential_qe inputs.pt2 inputs.pt1 K hK hcap a ha

/-- Bundle-level accessor for PT3. -/
theorem PotentialTheoryInputs.pt3_polarSets_have_area_zero
    (inputs : PotentialTheoryInputs) (S : Set ℂ)
    (hS : inputs.pt3.isPolar S) :
    volume S = 0 :=
  inputs.theorems.pt3_polarSets_have_area_zero inputs.pt3 S hS

/-- Bundle-level accessor for ENT entire-ness. -/
theorem PotentialTheoryInputs.ent_isEntire (inputs : PotentialTheoryInputs) :
    Differentiable ℂ inputs.ent.E :=
  inputs.theorems.ent_isEntire inputs.ent

/-- Bundle-level accessor for ENT real-on-real. -/
theorem PotentialTheoryInputs.ent_realOnReal (inputs : PotentialTheoryInputs)
    (x : ℝ) :
    Complex.im (inputs.ent.E x) = 0 :=
  inputs.theorems.ent_realOnReal inputs.ent x

/-- Bundle-level accessor for ENT strip boundedness. -/
theorem PotentialTheoryInputs.ent_boundedOnStrip (inputs : PotentialTheoryInputs)
    (z : ℂ) (hre : 0 < z.re) (him : Real.pi / 2 ≤ |z.im|) :
    ‖inputs.ent.E z‖ ≤ inputs.ent.stripBound :=
  inputs.theorems.ent_boundedOnStrip inputs.ent z hre him

/-- Bundle-level accessor for ENT divergence. -/
theorem PotentialTheoryInputs.ent_tendsToInfinity (inputs : PotentialTheoryInputs) :
    Filter.Tendsto (fun x : ℝ ↦ ‖inputs.ent.E x‖) Filter.atTop Filter.atTop :=
  inputs.theorems.ent_tendsToInfinity inputs.ent

theorem PotentialTheoryInputs.ent_re_tendsToInfinity
    (inputs : PotentialTheoryInputs) :
    Filter.Tendsto (fun x : ℝ ↦ (inputs.ent.E x).re) Filter.atTop Filter.atTop :=
  inputs.theorems.ent_re_tendsToInfinity inputs.ent

/-- PT1, exposed as a theorem-shaped wrapper. -/
theorem pt1_equilibriumPotential_eq_green
    {isPolar : Set ℂ → Prop} (pt1 : CapacityGreen.PT1 isPolar)
    (K : Set ℂ) (hK : IsCompact K) (hcap : pt1.capacity K = 1)
    (z : ℂ) (hz : z ∈ pt1.greenDomain K) :
    logPotential (pt1.equilibriumMeasure K) z = pt1.greenFunction K z :=
  pt1.equilibriumPotential_eq_green K hK hcap z hz

/-- PT1 q.e. theorem wrapper. -/
theorem pt1_equilibriumPotential_qe
    {isPolar : Set ℂ → Prop} (pt1 : CapacityGreen.PT1 isPolar)
    (K : Set ℂ) (hK : IsCompact K) (hcap : pt1.capacity K = 1) :
    ∃ N : Set ℂ, isPolar N ∧
      ∀ z : ℂ, z ∈ K \ N → logPotential (pt1.equilibriumMeasure K) z = 0 :=
  pt1.equilibriumPotential_qe K hK hcap

theorem pt1_equilibriumPotential_filledHull_qe
    {isPolar : Set ℂ → Prop} (pt1 : CapacityGreen.PT1 isPolar)
    (K : Set ℂ) (hK : IsCompact K) (hcap : pt1.capacity K = 1) :
    ∃ N : Set ℂ, isPolar N ∧
      ∀ z : ℂ, z ∈ pt1.filledHull K \ N →
        logPotential (pt1.equilibriumMeasure K) z = 0 :=
  pt1.equilibriumPotential_filledHull_qe K hK hcap

theorem pt1_equilibriumMeasure_supportedOnK
    {isPolar : Set ℂ → Prop} (pt1 : CapacityGreen.PT1 isPolar)
    (K : Set ℂ) (hK : IsCompact K) (hcap : pt1.capacity K = 1) :
    pt1.equilibriumMeasure K Kᶜ = 0 :=
  pt1.equilibriumMeasure_supportedOnK K hK hcap

/-- PT2 q.e. theorem wrapper. -/
theorem pt2_balayagePotential_qe
    {isPolar : Set ℂ → Prop} (pt2 : GreenBalayage.PT2 isPolar)
    (pt1 : CapacityGreen.PT1 isPolar) (K : Set ℂ) (hK : IsCompact K)
    (hcap : pt1.capacity K = 1) (a : ℂ) (ha : a ∉ pt1.filledHull K) :
    ∃ N : Set ℂ, isPolar N ∧
      ∀ z : ℂ, z ∈ pt1.filledHull K \ N →
        logPotential (pt2.harmonicMeasure K a) z =
          Real.log ‖z - a‖ - pt1.greenFunction K a :=
  pt2.balayagePotential_qe pt1 K hK hcap a ha

/-- PT3, exposed as a theorem-shaped wrapper. -/
theorem pt3_polarSets_have_area_zero (pt3 : ExternalInputs.PT3)
    (S : Set ℂ) (hS : pt3.isPolar S) :
    volume S = 0 :=
  pt3.polarSets_have_area_zero S hS

/-- ENT, exposed as a theorem-shaped wrapper for entire-ness. -/
theorem ent_isEntire (ent : EntireSeparator.ENT) :
    Differentiable ℂ ent.E :=
  ent.E_isEntire

/-- ENT, exposed as theorem-shaped wrappers on the separator contract. -/
theorem ent_realOnReal (ent : EntireSeparator.ENT) (x : ℝ) :
    Complex.im (ent.E x) = 0 :=
  ent.E_realOnReal x

theorem ent_boundedOnStrip (ent : EntireSeparator.ENT) (z : ℂ)
    (hre : 0 < z.re) (him : Real.pi / 2 ≤ |z.im|) :
    ‖ent.E z‖ ≤ ent.stripBound :=
  ent.E_boundedOnStrip z hre him

theorem ent_re_tendsToInfinity (ent : EntireSeparator.ENT) :
    Filter.Tendsto (fun x : ℝ ↦ (ent.E x).re) Filter.atTop Filter.atTop :=
  ent.E_re_tendsToInfinity

end Formalization.EHP.PotentialTheory
