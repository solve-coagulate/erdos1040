import Formalization.EHP.Dependencies.PT3SubharmonicCore

namespace Formalization.EHP.Dependencies.PT3A3LogWitnessEndpoints

open PT3SubharmonicCore

theorem singular_locus (a z : ℂ) :
    logNormE a z = (⊥ : EReal) ↔ z = a := by
  exact logNormE_eq_bot_iff a z

theorem no_top (a z : ℂ) :
    logNormE a z ≠ (⊤ : EReal) := by
  exact logNormE_ne_top a z

theorem nontrivial_at_translate (a : ℂ) :
    logNormE a (a + 1) ≠ (⊥ : EReal) := by
  exact logNormE_ne_bot_at_add_one a

end Formalization.EHP.Dependencies.PT3A3LogWitnessEndpoints
