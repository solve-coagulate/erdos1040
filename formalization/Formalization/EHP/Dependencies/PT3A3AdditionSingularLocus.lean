import Formalization.EHP.Dependencies.PT3SubharmonicCore

namespace Formalization.EHP.Dependencies.PT3A3AdditionSingularLocus

theorem left_bot
    (u v : ℂ → EReal) (hV : ∀ z, v z ≠ (⊤ : EReal)) (z : ℂ)
    (hz : u z = (⊥ : EReal)) :
    u z + v z = (⊥ : EReal) := by
  simp [hz, hV z]

theorem right_bot
    (u v : ℂ → EReal) (hU : ∀ z, u z ≠ (⊤ : EReal)) (z : ℂ)
    (hz : v z = (⊥ : EReal)) :
    u z + v z = (⊥ : EReal) := by
  simp [hz, hU z]

theorem union_subset
    (u v : ℂ → EReal)
    (hU : ∀ z, u z ≠ (⊤ : EReal))
    (hV : ∀ z, v z ≠ (⊤ : EReal)) :
    {z | u z = (⊥ : EReal)} ∪ {z | v z = (⊥ : EReal)} ⊆
      {z | u z + v z = (⊥ : EReal)} := by
  rintro z (hz | hz)
  · exact left_bot u v hV z hz
  · exact right_bot u v hU z hz

end Formalization.EHP.Dependencies.PT3A3AdditionSingularLocus
