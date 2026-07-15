import Formalization.EHP.Dependencies.PT3SubharmonicCore

namespace Formalization.EHP.Dependencies.PT3A3LogWitnessLocus

open PT3SubharmonicCore

theorem bot_locus_eq_singleton (a : ℂ) :
    {z : ℂ | logNormE a z = (⊥ : EReal)} = ({a} : Set ℂ) := by
  ext z
  simp [logNormE_eq_bot_iff]

end Formalization.EHP.Dependencies.PT3A3LogWitnessLocus
