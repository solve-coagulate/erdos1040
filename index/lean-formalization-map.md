# Lean Formalization Map: Capacity-One Theorem

## Purpose

**Workflow status:** this page is a historical map of the frozen conditional
integration boundary, not a work order. Do not add interfaces, enlarge records,
or write adapters from this page. Current work starts from the human proof
trees and A1--A15 source ledger in
[`dependency-proofs/atom-source-status-audit.md`](../dependency-proofs/atom-source-status-audit.md).

This is a proof-engineering contract for the detailed human proof in
[`atoms/external-circle-capacity-one-theorem.md`](../atoms/external-circle-capacity-one-theorem.md).
The repository now has a local mathlib project in `formalization/` and a
last-recorded compiled endgame foundation: finite root-counting measures, root-polynomial
factorization and a.e. log-product, conditional finite-measure area transfer,
the strict-sublevel variant, and the fixed-disk `Lp`/strong-law bridges. The
four-interface overlay, complete construction stages, and root endgame
compiled in `CapacityOneFourInterfaceDraft.lean` at that checkpoint, which is
in the normal Lake import graph. The dependency staging modules and the
foreground audit script have since been rerun after the current PT3 boundary
refactor; this map specifies the exact interfaces and remaining mathematical
review obligations. Passing checks validate local wiring and proof terms, not
the still-external PT1--PT3 and ENT classical source results.

The field-by-field audit is maintained in
[`index/lean-interface-correspondence.md`](lean-interface-correspondence.md).
That page records the actual current Lean types, including remaining domain
mismatches, and is the authoritative checklist for resolving PT1--PT3 and ENT.

The separate proof workspaces are documented in
[`dependency-proofs/README.md`](../dependency-proofs/README.md), with isolated
Lean staging modules under `Formalization/EHP/Dependencies/`. These modules
are deliberately outside the conditional theorem's import path.

## Target Theorem

For compact `K : Set ℂ`, if `capacity K = 1`, then the infimum of the
Lebesgue areas of strict unit lemniscates of monic polynomials whose roots lie
in `K` is zero.

## Frozen Historical Conditional Interfaces

Each interface below is preserved only so the conditional theorem remains a
stable regression artifact. It is not a new formalization target. Any future
unconditional work must first close the corresponding human proof atoms and
their source obligations; only then may completed mathematics replace an
interface in a separately reviewed change.

| ID | Interface | Human source |
| --- | --- | --- |
| PT1 | Apply the equilibrium theorem directly to the filled hull `H=filledHull K`; its equilibrium measure is supported on `∂H⊆K`, has zero project potential q.e. on `H` at capacity one, and equals the positive, continuous exterior Green function. | Saff, arXiv:1010.3760, Definition 1.8, Theorem 1.9 and outer-boundary discussion, Theorem 1.12, and Definition 3.4/equation (3.1). |
| PT2 | For a filled compact `H` and one point `a∈ℂ\H`, apply the unbounded-domain balayage theorem to the exterior component; its q.e. identity is on the complement of that domain, namely the whole `H`, with correction `g_H(a,∞)`. | Saff, arXiv:1010.3760, equations (3.14)--(3.16); Saff--Totik, Theorem II.4.4, p. 115; Pritsker, arXiv:math/0101166, (5.11) as normalization cross-check. |
| PT3 | A polar subset of `ℂ` has two-dimensional Lebesgue measure zero. | Ransford, §3.5. |
| ENT | There is an entire `E`, real on `ℝ`, bounded on `{Re z>0, |Im z|≥π/2}`, and with `E(x)->∞` as `x->∞`. | Krishnapur--Lundberg--Ramachandran, arXiv:2503.18270, statement preceding (7). |

The formal proof should depend only on these interfaces, not on informal
phrases such as “standard balayage.”
If any of PT1--PT3 or ENT is not yet proved in Lean, the repository should
carry that gap explicitly as a named imported interface or dedicated local
theorem file. It should not be hidden as a premise inside the final capacity-
one theorem.

## Existing/Frozen Lean Modules

The following modules document the existing conditional boundary and compiled
local infrastructure. They are not a queue for adding more interface layers.

### `EHP/LogPotential`

- finite positive Borel measures on `ℂ`;
- target design: `logPotential : Measure ℂ -> ℂ -> EReal` with the convention
  `∫ log |z-w| dμ(w)`; the current compiled implementation is a provisional
  real-valued Bochner formula and still needs the semantic conversion recorded
  in `dependency-proofs/boundary-refactor.md`;
- local integrability of the logarithmic kernel;
- continuity of `a ↦ log|.-a|` into `L¹(D_R)` for compactly constrained `a`.

### `EHP/CapacityGreen`

- logarithmic capacity and filled polynomial hull;
- equilibrium measure and Green function at infinity;
- polar sets and q.e. predicates;
- the PT1 interface.

### `EHP/GreenBalayage`

- harmonic measure for an exterior Green domain;
- one-pole Green balayage and its q.e. potential identity;
- finite positive superpositions and finite unions of polar exceptional sets;
- support and positivity of the swept measure.

### `EHP/EntireSeparator`

- the ENT interface;
- the entire-function differentiability claim needed to express “entire” in
  Lean;
- circle averaging of an entire power series with real coefficients;
- strip-area estimate and uniform Taylor approximation;
- conclusion: `universal_harmonic_polynomial_separator`.

### `EHP/RootApproximation`

- finite root-log sums and their `L1` continuity under root movement
  (**implemented** in `EHP/RootApproximation`);
- equal-weight empirical approximation of probability measures, preferably by
  the Banach-valued strong law rather than manual rational-weight rounding;
- empirical root measures and local `L¹` convergence of their potentials;
- Chebyshev area transfer;
- zero area of a nonconstant polynomial's real-algebraic level boundary.

### `EHP/PolynomialLevelBoundary`

This remains a useful independent local result, but the four-interface draft
does not make it an external input: `EHP/AreaTransfer` now also proves a
strict-sublevel estimate, and the root-polynomial a.e. identity handles the
finite root set directly in the endgame.

### Implemented analytic foundation

`EHP/LogKernel` now supplies the required preceding module. It proves:

1. local integrability of the kernel, using `‖z‖⁻¹ + ‖z‖` domination in real
   dimension two;
2. `L1` translation continuity for every integrable real-valued function;
3. fixed-disk `L1` continuity of the translated kernel via a cutoff, including
   the arbitrary-center theorem `tendsto_eLpNorm_logKernel_restrict`.

`EHP/RootApproximation` now packages the fixed-disk kernel as an integrable
`Lp`-valued map and supplies the `ProbabilityTheory.strong_law_ae` bridge used
by the compiled capacity-one stage. Its design trail is tracked in
[`investigations/2026-07-12-lean-empirical-strong-law.md`](../investigations/2026-07-12-lean-empirical-strong-law.md).

### `EHP/CapacityOne`

The final file imports the preceding modules and follows the four numbered
sections of the detailed human proof: separator, exterior-circle realization,
positivity-to-roots conversion, and the infimum conclusion. It defines the
positive-degree strict lemniscate infimum and proves its nonnegativity. The
active overlay defines concrete `SeparatorOutput`, `FiniteBalayageOutput`,
and `PositivePotentialWitnessExternal` types; the finite-polar-union,
positivity, and composition steps compile. The complete four-interface
construction theorem is implemented in
`CapacityOneFourInterfaceDraft.lean` and depends on PT1--PT3 and ENT only.
The old stage implementation records remain only as a compiling migration
scaffold.

### Boundary vocabulary modules

- `EHP/CapacityGreen` for the explicit capacity-geometry record, filled hull,
  equilibrium measure, and PT1
- `EHP/GreenBalayage` for PT2 and the balayage vocabulary, including explicit
  compact-set/exterior-pole hypotheses, the support field, and locally proved
  finite-superposition mass/support lemmas
- `EHP/EntireSeparator` for ENT and separator vocabulary, including the
  differentiability witness for the entire separator
- `EHP/ExternalInputs` for the remaining generic explicit classical input PT3

## Current Bottom-Up Order

1. Select one A1--A15 atom from the dependency audit.
2. Read its depth-first tree and source-import packet.
3. Close the human leaves recursively, down to elementary mathematics,
   Mathlib-supported results, or an exact verified external theorem.
4. Record the exact blocker if a leaf is not locally provable; do not encode
   it as another Lean interface.
5. Formalize only a closed local atom, and audit its proof dependencies.
6. Integrate completed atoms only in a separately reviewed replacement of the
   frozen conditional input.

The existing four-interface theorem may be checked as a regression test, but
it must not drive this order or acquire new contracts.

## Completion Criterion

The human proof should not be called Lean-ready merely because its high-level
idea is clear.  It meets this map only when every use of PT1--PT3 and ENT has
a matching theorem declaration, every q.e. set is represented by an explicit
polar exceptional set, and every potential integral has stated measurability
and finiteness conditions.
