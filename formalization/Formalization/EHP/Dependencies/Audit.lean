/-
Read-only audit entry point for the refactored dependency packages.

This file is intentionally outside the normal Lake import graph. Compile the
materialized staging modules first, then run this file directly. It prints the
small refactored bundle and each package boundary without manufacturing any
values of those structures.
-/

import Formalization.EHP.Dependencies.ExternalBundle
import Formalization.EHP.Dependencies.Atomlessness
import Formalization.EHP.Dependencies.PolarConvention
import Formalization.EHP.Dependencies.PT3SubharmonicSource
import Formalization.EHP.Dependencies.PT3SubharmonicCore
import Formalization.EHP.Dependencies.PT1Capacity
import Formalization.EHP.Dependencies.PT1Equilibrium
import Formalization.EHP.Dependencies.PT2HarmonicMeasure
import Formalization.EHP.Dependencies.PT2Balayage
import Formalization.EHP.Dependencies.ENTSource
import Formalization.EHP.Dependencies.PT3Subharmonic
import Formalization.EHP.Dependencies.PT1Adapter
import Formalization.EHP.Dependencies.PT2Adapter
import Formalization.EHP.Dependencies.ENTAdapter

open Formalization.EHP.Dependencies
open Formalization.EHP.Dependencies.RefactoredBoundary

/-! The shared potential is canonical, and `PotentialKernel` is only a marker. -/
#print PotentialKernel
#print logKernelE
#print signedERealIntegral
#print extendedLogPotential
#print logKernelFinite

/- The PT3 source vocabulary is concrete, not an arbitrary predicate field. -/
#print PT3SubharmonicCore.normalizedCircleMeasure
#print PT3SubharmonicCore.normalizedCircleMeasure_univ
#print PT3SubharmonicCore.normalizedCircleMeasure_isProbabilityMeasure
#print PT3SubharmonicCore.logNormE
#print PT3SubharmonicCore.logNormE_eq_bot_iff
#print PT3SubharmonicCore.logNormE_ne_top
#print PT3SubharmonicCore.logNormE_ne_bot_at_add_one
#print PT3SubharmonicCore.circleMeanEReal
#print PT3SubharmonicCore.circleMeanFinite
#print PT3SubharmonicCore.SubharmonicOn

/-! The final refactored dependency bundle. -/
#print CapacityOneExternalInputs
#print PT3
#print PT1
#print PT2
#print ENT

/-! The source-only contracts consumed by the adapters. -/
#print PT3SubharmonicSource.Source
#print PT1Geometry.exterior_eq_filledHull_compl
#print PT1Capacity.Source
#print PT1Capacity.Source.capacity_filledHull
#print PT1Capacity.Source.capacity_filledHull_eq_one
#print PT1Equilibrium.Source
#print PT2HarmonicMeasure.Source
#print PT2Balayage.Source
#print ENTSource.KLRSource

/-! The shared A14/A15 source-facing contracts. -/
#print Atomlessness.FiniteEnergySource
#print Atomlessness.HarmonicPolarSource
#print Atomlessness.logEnergyKernel
#print Atomlessness.energyPotential
#print Atomlessness.logarithmicEnergy
#print Atomlessness.FiniteLogEnergy
#print PolarConvention.Source
#print PolarConvention.SourceExtendedQEWitness

/-! Local consequence audit: these declarations are checked wiring lemmas, not
project-defined axioms or source-theorem placeholders. -/
#print axioms PT3SubharmonicCore.normalizedCircleMeasure_univ
#print axioms PT3SubharmonicCore.normalizedCircleMeasure_isProbabilityMeasure
#print axioms PT3SubharmonicCore.logNormE_eq_bot_iff
#print axioms PT1Geometry.filledHull_isCompact
#print axioms PT1Geometry.exterior_eq_filledHull_compl
#print axioms PT1Geometry.subset_filledHull'
#print axioms PT1Geometry.frontier_filledHull_subset
#print axioms PT1Geometry.Source.outerBoundary_subset_frontier
#print axioms PT1Capacity.Source.capacity_filledHull
#print axioms PT1Capacity.Source.capacity_filledHull_eq_one
#print axioms PT3Subharmonic.Source.finite_ae_on_compact
#print axioms PT3Subharmonic.polar_area_zero
#print axioms PT3Subharmonic.finite_polar_union
#print axioms PT1Adapter.toPT1
#print axioms PT2Adapter.toPT2
#print axioms ENT.re_tendsToInfinity_of_klrSource
#print axioms ENT.toRefactoredENT
