/-
PT3 classical subharmonic source contract.

This module contains only the standard planar subharmonic facts consumed by
the local polar-set constructor. Area-nullness and finite-union closure are
derived elsewhere and are not source fields here.
-/

import Mathlib
import Formalization.EHP.Dependencies.ERealFiniteAE
import Formalization.EHP.Dependencies.PT3SubharmonicCore

open MeasureTheory

namespace Formalization.EHP.Dependencies.PT3SubharmonicSource

abbrev SubharmonicOn :=
  Formalization.EHP.Dependencies.PT3SubharmonicCore.SubharmonicOn

noncomputable abbrev logNormE :=
  Formalization.EHP.Dependencies.PT3SubharmonicCore.logNormE

structure Source where
  locally_eRealIntegrable_on_compact :
    ∀ (u : ℂ → EReal) (Ω : Set ℂ), SubharmonicOn u Ω →
      IsConnected Ω →
      (∃ z ∈ Ω, u z ≠ ⊥) →
      ∀ C : Set ℂ, IsCompact C → C ⊆ Ω →
        Formalization.EHP.Dependencies.ERealFiniteAE.ERealLIntegrable
          u (volume.restrict C)
  subharmonic_add :
    ∀ (u v : ℂ → EReal) (Ω : Set ℂ),
      SubharmonicOn u Ω → SubharmonicOn v Ω →
      IsConnected Ω →
      (∃ z ∈ Ω, u z ≠ ⊥ ∧ v z ≠ ⊥) →
      SubharmonicOn (fun z ↦ u z + v z) Ω
  logNorm_subharmonic :
    ∀ a : ℂ, SubharmonicOn (logNormE a) Set.univ

end Formalization.EHP.Dependencies.PT3SubharmonicSource
