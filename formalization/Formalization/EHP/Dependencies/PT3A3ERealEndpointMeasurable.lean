import Mathlib

namespace PT3A3ERealEndpointMeasurable

theorem measurableSet_endpoints :
    MeasurableSet ({(⊥ : EReal), (⊤ : EReal)} : Set EReal) := by
  simpa [Set.mem_insert_iff, Set.mem_singleton_iff, or_comm] using
    (MeasurableSet.union (measurableSet_singleton (⊥ : EReal))
      (measurableSet_singleton (⊤ : EReal)))

end PT3A3ERealEndpointMeasurable
