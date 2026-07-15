import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3AdditionUSCNeighborhoodIntersectionBasic

theorem inter_mem_nhds {α : Type*} [TopologicalSpace α] {z : α}
    {U V : Set α} (hU : U ∈ nhds z) (hV : V ∈ nhds z) : U ∩ V ∈ nhds z := by
  exact Filter.inter_mem hU hV

theorem mem_inter_of_mem {α : Type*} {U V : Set α} {z : α}
    (hzU : z ∈ U) (hzV : z ∈ V) : z ∈ U ∩ V := by
  exact ⟨hzU, hzV⟩

end Formalization.EHP.Dependencies.PT3A3AdditionUSCNeighborhoodIntersectionBasic
