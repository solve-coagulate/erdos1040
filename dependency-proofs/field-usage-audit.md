# External-interface field-usage audit

## Scope

This audit distinguishes three roles:

- `theorem-used`: consumed directly or transitively by the canonical
  four-interface conditional theorem;
- `adapter-used`: needed to construct a faithful PT1/PT2/ENT value from the
  classical source package, even if the final implication does not inspect it;
- `legacy-only`: present in the historical scaffold but not required by the
  canonical four-interface path.

The canonical implementation inspected here is
`CapacityOneFourInterfaceDraft.lean`. `CapacityOne.lean` is also inspected
because the four-interface file reuses its output structures and local helper
theorems.

## PT1

| Field/group | Role | Evidence or reason |
| --- | --- | --- |
| `capacity`, `filledHull` | `theorem-used` | Used throughout the target hypotheses, domains, and support/integrability statements |
| `filledHull_isCompact` | `theorem-used` | Used for disk containment, finite measure, continuity, and integrability |
| `subset_filledHull` | `theorem-used` | Used to transfer equilibrium support on `K` into the filled hull |
| `frontier_filledHull_subset` | `adapter-used` | Needed to transfer source outer-boundary support through `frontier (filledHull K)` to `K` in the PT1/PT2 adapters; not directly inspected by the current theorem because legacy PT1/PT2 already assert support on `K` |
| `capacity_filledHull` | `adapter-used`/`legacy-only` | Geometric capacity package fact, now isolated in `PT1Capacity.Source`; not used by the current implication, but required if the public PT1 record is also the source-theory geometry package |
| `equilibriumMeasure`, probability, support | `theorem-used` | Used in separator averages, normalization, finite-mass, and root approximation |
| `greenFunction` | `theorem-used` | Used in the exterior-circle potential and Fourier identity |
| `greenDomain`, `greenDomain_eq_filledHull_compl` | `theorem-used` | Used to identify exterior points in the Green identity |
| `greenDomain_subset_compl` | `removed from refactored boundary` | It follows from `greenDomain_eq_filledHull_compl` and `subset_filledHull`; no separate source field is required |
| Green positivity | `theorem-used` | Used in the positive exterior buffer |
| Green continuity | `theorem-used` | Used in the circle/kernel integrability and continuity arguments |
| `equilibriumPotentialWitness` | `theorem-used` | Refactored field carrying one named filled-hull q.e. exceptional set, identity, kernel integrability, and extended-real/Bochner conversion |
| `equilibriumExteriorIdentity` | `theorem-used` | Used for the exterior Green potential identity |
| legacy `equilibriumPotential_qe` and separate integrability fields | `legacy-only` | Historical scaffold fields; they are not part of the refactored PT1 source contract |

The geometry fields marked `adapter-used` should remain in the source package
contract, but they need not all be fields of the minimal final implication
record. The migration must choose explicitly between a rich auditable PT1
package and a minimal theorem-facing projection; it must not leave the choice
implicit.

## PT2

| Field/group | Role | Evidence or reason |
| --- | --- | --- |
| `harmonicMeasure` | `theorem-used` | Used in the finite balayage measure and logarithmic potential; supplied by `PT2HarmonicMeasure.Source` |
| probability | `theorem-used` transitively | Used by `GreenBalayage.finite_balayage_finite_mass` and `finite_balayage_nonzero`, called by the finite-circle output constructor; supplied by `PT2HarmonicMeasure.Source` |
| support on `K` | `theorem-used` transitively | Used by `GreenBalayage.finite_balayage_supportedOnK`; transferred by `PT2Adapter` from `frontier (greenDomain K)` support |
| `balayagePotential` | `theorem-used` | Supplies each pole identity and the exceptional sets through one named witness; supplied by `PT2Balayage.Source` |
| matching q.e. integrability | `theorem-used` | Supplies integrability for finite measure superposition |
| `finitePolarUnion` | `theorem-used` in legacy path; `adapter-used` in refactored path | Used by the legacy finite-output exceptional-union theorem; the refactored boundary moves the same theorem to PT3 |

## PT3

| Field/group | Role | Evidence or reason |
| --- | --- | --- |
| shared `isPolar` | `theorem-used` | Types every PT1/PT2 exceptional set and the area theorem |
| area-nullness | `theorem-used` | Converts the final polar exceptional set into an area bound |
| finite-union closure | `theorem-used` in legacy path; `theorem-used` via PT3 in refactored path | Needed to combine finitely many pole exceptional sets |

## ENT

| Field/group | Role | Evidence or reason |
| --- | --- | --- |
| `E` | `theorem-used` | Used in the separator construction |
| `E_isEntire` | `theorem-used` | Used for continuity and circle averaging |
| `E_realOnReal` | `adapter-used` only | Used to derive positive real-part divergence from the source asymptotic, but not inspected by the final theorem once `E_re_tendsToInfinity` is supplied |
| `stripBound` and strip bound | `theorem-used` | Used in the strip-area estimate |
| `E_re_tendsToInfinity` | `theorem-used` through `EntireSeparator.exists_real_re_gt_after` | Supplies the separator parameter beyond the required cutoffs |

## Boundary decision

The current compiled interfaces are preserved until migration, so their
historical fields remain visible and auditable. The intended refactored
boundary should expose:

1. a rich PT1 source package containing the geometry needed by the PT1/PT2
   adapters;
2. a theorem-facing projection containing only fields consumed by the final
   implication, if minimizing the public theorem boundary is a goal;
3. a refactored ENT output without `E_realOnReal` if the source-asymptotic
   adapter has already discharged it;
4. PT3 finite-union closure, so it is not duplicated in PT2.

No field is removed from the current compiled path based solely on this text.
Any removal must be made in the refactored draft first and then checked against
the full source-adapter constructors.

## Status

Status: `needs-check`.

This is a usage classification, not a proof of any external field.
