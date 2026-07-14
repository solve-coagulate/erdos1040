# Atom/source/status audit

## Purpose

This is the crosswalk between the fifteen assumption-register items and the
working proof records. It prevents a source citation from being mistaken for
a proved atom. The authoritative mathematical status remains in
[`assumption-register.md`](assumption-register.md) and
[`source-theorem-ledger.md`](source-theorem-ledger.md); this page records the
next concrete audit action for each item.

The complete tree/local/historical coverage matrix is
[`atom-proof-tree-index.md`](atom-proof-tree-index.md).

Evidence labels:

- `local-proof`: a human argument and checked local Lean declaration exist;
- `assembly`: local consequences compile, but an upstream source obligation
  remains;
- `source-required`: the required classical theorem has not been proved or
  imported;
- `historical`: context/provenance only, not part of the active boundary;
- `blocked`: the exact missing mathematical result is recorded and work must
  not be disguised as interface construction.

## A1–A15 crosswalk

| ID | Proof record | Evidence now present | Honest status | Next audit action |
| --- | --- | --- | --- | --- |
| A1 | [`ENT/proof-draft.md`](ENT/proof-draft.md), [`ENT/source-normalization.md`](ENT/source-normalization.md), [`A1-separator-entire-function.md`](ENT/atoms/A1-separator-entire-function.md), and [A1 tree](ENT/atoms/A1-separator-entire-function-proof-tree.md) | Source attribution and exact contract; construction convergence, strip estimate, and asymptotic remainder are separate unresolved leaves | `source-required` | Verify the NPS formula and KLR translation, then close the convergence, strip-bound, and asymptotic leaves |
| A2 | [`ENT/proof-draft.md`](ENT/proof-draft.md) and [`A2-asymptotic-real-growth.md`](ENT/atoms/A2-asymptotic-real-growth.md) | Elementary ratio-to-real-growth proof and checked adapter | `assembly` | Keep A2 as a local theorem conditional only on A1's ordinary asymptotic hypotheses |
| A3 | [`PT3/definition-and-proof-draft.md`](PT3/definition-and-proof-draft.md), [`PT3/lean-api-draft.md`](PT3/lean-api-draft.md), [explicit A3 atoms](PT3/atoms/), and the [A3 integrability](PT3/atoms/A3-local-integrability-proof-tree.md), [addition](PT3/atoms/A3-subharmonic-addition-proof-tree.md), and [singleton](PT3/atoms/A3-logarithmic-singleton-proof-tree.md) trees | Concrete definitions plus recursively decomposed human records for local integrability, addition, and the logarithmic witness; source leaves remain unproved | `source-required` | Close the negative-part local-integrability theorem, exact extended-real addition theorem, and logarithmic-kernel subharmonicity under the project conventions |
| A4 | [`PT3/proof-draft.md`](PT3/proof-draft.md), [`PT3/atoms/A4-polar-area-nullness.md`](PT3/atoms/A4-polar-area-nullness.md), and [A4 tree](PT3/atoms/A4-polar-area-nullness-proof-tree.md) | Disk-exhaustion assembly with explicit finite-integral-to-null-set and countable-cover leaves | `assembly` | Close A3 local integrability and the extended-real positive-measure integral lemma |
| A5 | [`PT3/proof-draft.md`](PT3/proof-draft.md), [`PT3/atoms/A5-finite-polar-union.md`](PT3/atoms/A5-finite-polar-union.md), and [A5 tree](PT3/atoms/A5-finite-polar-union-proof-tree.md) | Finite witness-sum assembly with explicit common-finite-point and endpoint leaves | `assembly` | Close A3 addition and finite-a.e. leaves; remove any duplicate PT2 contract |
| A6 | [`PT1/geometry-proof-draft.md`](PT1/geometry-proof-draft.md), [`PT1/capacity-invariance.md`](PT1/capacity-invariance.md), [A6 geometry tree](PT1/atoms/A6-filled-hull-geometry-proof-tree.md), [A6 capacity tree](PT1/atoms/A6-capacity-invariance-proof-tree.md), and [explicit A6 atoms](PT1/atoms/) | Separate human records now expose component topology, frontier, outer-domain, and capacity-normalization leaves | `source-required` | Close the exact planar component/outer-boundary theorem and one general capacity-invariance route; then verify local consequences independently |
| A7 | [`PT1/saff-equilibrium-audit.md`](PT1/saff-equilibrium-audit.md), [`PT1/proof-draft.md`](PT1/proof-draft.md), [`A7-equilibrium-frostman.md`](PT1/atoms/A7-equilibrium-frostman.md), and [A7 tree](PT1/atoms/A7-equilibrium-frostman-proof-tree.md) | Source theorem identification, sign translation, and named-witness requirements are separated into measure, support, q.e., and convention leaves | `source-required` | Verify equilibrium existence, outer-boundary support, Frostman q.e. identity, exterior identity, and shared exceptional-set semantics |
| A8 | [`PT1/filled-hull-continuation.md`](PT1/filled-hull-continuation.md) | Explicit fallback contract, not used by active route | `historical` | Do not formalize unless the active source route fails; retain as a documented fallback |
| A9 | [`PT1/saff-equilibrium-audit.md`](PT1/saff-equilibrium-audit.md), [`PT1/source-normalization-and-proof-draft.md`](PT1/source-normalization-and-proof-draft.md), [`A9-green-theory.md`](PT1/atoms/A9-green-theory.md), and [A9 tree](PT1/atoms/A9-green-theory-proof-tree.md) | Source definition and normalization are separated from domain, regularity, positivity, and asymptotic leaves | `source-required` | Verify Green existence, harmonicity/continuity, strict positivity, and capacity-normalized asymptotics on the selected exterior domain |
| A10 | [`potential-kernel-conversion.md`](potential-kernel-conversion.md), [`potential-kernel-integrability.md`](potential-kernel-integrability.md), [A10 human atoms](shared/atoms/), and [A10 source-finiteness tree](shared/atoms/A10-source-finiteness-proof-tree.md) | Local signed-integral/measurability bridge; source finiteness semantics are separated from conversion | `assembly` | Prove or import componentwise extended-real finiteness on the same q.e. complement before claiming conversion for source measures |
| A11 | [`PT2/saff-balayage-audit.md`](PT2/saff-balayage-audit.md), [`PT2/proof-draft.md`](PT2/proof-draft.md), [`A11-harmonic-measure.md`](PT2/atoms/A11-harmonic-measure.md), and [A11 tree](PT2/atoms/A11-harmonic-measure-proof-tree.md) | Harmonic-measure source and domain are separated from probability, mass, support, and boundary-transfer leaves | `source-required` | Verify the exact exterior-domain balayage theorem, point-mass admissibility, mass preservation, and support transfer |
| A12 | [`PT2/saff-balayage-audit.md`](PT2/saff-balayage-audit.md), [`PT2/proof-draft.md`](PT2/proof-draft.md), [`A12-one-pole-balayage.md`](PT2/atoms/A12-one-pole-balayage.md), and [A12 tree](PT2/atoms/A12-one-pole-balayage-proof-tree.md) | Balayage identity is separated into source q.e. theorem, whole-hull domain, sign, and Green-normalization leaves | `source-required` | Verify whole-filled-hull q.e. domain, correction constant, source/project sign, and polarity against the source |
| A13 | [`PT2/proof-draft.md`](PT2/proof-draft.md), [`potential-kernel-integrability.md`](potential-kernel-integrability.md), [`A13-shared-exceptional-witness.md`](PT2/atoms/A13-shared-exceptional-witness.md), and [A13 tree](PT2/atoms/A13-shared-exceptional-witness-proof-tree.md) | Named witness record separates one-set polarity, component finiteness, atomlessness, and local conversion | `source-required` | Obtain or prove one source witness carrying identity, component finiteness, and atomlessness on the same complement |
| A14 | [`atomlessness-proof-draft.md`](atomlessness-proof-draft.md), the [A3 singleton atom](PT3/atoms/A3-logarithmic-singleton-witness.md), [`A14-source-atomlessness.md`](shared/atoms/A14-source-atomlessness.md), and [A14 tree](shared/atoms/A14-source-atomlessness-proof-tree.md) | Singleton polarity is local; source-measure invisibility and finite-energy atomlessness are separate external routes | `source-required` | Choose one route per source measure and state its exact theorem, or preserve a genuine extended-real identity instead of converting |
| A15 | [`PT3/polar-convention-equivalence.md`](PT3/polar-convention-equivalence.md), [`A15-polar-convention.md`](shared/atoms/A15-polar-convention.md), and [A15 tree](shared/atoms/A15-polar-convention-proof-tree.md) | Project predicate and source-convention bridge are decomposed into both implication directions and witness reuse | `source-required` | Prove both directions of source/project polarity equivalence, including outer capacity, q.e., and shared-exceptional-set conventions |

## Findings

1. The four-interface boundary is fully represented, but most rows are
   assemblies or source obligations rather than completed dependency proofs.
2. A2, A4, A5, A10, and A13 contain meaningful local work, but their status
   must not be promoted until the upstream source fields they consume are
   available.
3. A8 is not active proof debt. It is retained only to prevent rediscovering
   the fallback route if the source theorem formulation changes.
4. The atom library contains both active proof atoms and historical/source
   summaries. `index/claim-index.md` is a broad inventory, not evidence that
   every `proven` label has a Lean proof or that every source citation has
   been audited.
5. `atoms/area-transfer.md` now demonstrates the required evidence format:
   historical provenance, human proof, direct Lean declaration, and proof
   trail are separate.

## Frozen integration artifact

The existing conditional theorem remains the integration regression artifact:

- theorem source: [`CapacityOneFourInterfaceDraft.lean`](../formalization/Formalization/EHP/CapacityOneFourInterfaceDraft.lean);
- read-only audit: [`CapacityOneAudit.lean`](../formalization/Formalization/EHP/CapacityOneAudit.lean).

The theorem source explicitly contains no `axiom`, `sorry`, or `admit`; its
mathematical inputs are the four explicit PT1/PT2/PT3/ENT records. This does
not prove those records inhabited. The artifact must remain unchanged while
the human dependency atoms are developed; no new interface or adapter should
be added to it as a substitute for proving an atom.

6. A repository-wide metadata pass found that all 47 non-template atom files
   have explicit status, evidence type, and source sections. This is only a
   structural check: `reference`, `definition`, `source-summary`,
   `source-required`, `conditional-human-assembly`, and failure labels are
   deliberately not proof evidence. Reference and historical pages retain
   bibliography-level provenance, while active claims link either to a local
   proof/tree or to a named unresolved source obligation. No page may use a
   bibliography citation alone to justify a `proven` dependency.

7. Composite local atoms also require depth-first proof trees. The first such
   tree is [`local-analytic/root-counting-proof-tree.md`](local-analytic/root-counting-proof-tree.md);
   it deliberately leaves translation continuity and local logarithmic
   integrability unresolved until their own elementary leaves are checked.
   The corresponding cone-separation tree is
   [`local-analytic/l1-cone-separation-proof-tree.md`](local-analytic/l1-cone-separation-proof-tree.md);
   its first functional-analysis leaf is the exact finite-measure
   `L¹`/`L∞` duality theorem.
   The exterior-buffer tree is
   [`local-analytic/exterior-buffer-proof-tree.md`](local-analytic/exterior-buffer-proof-tree.md);
   its first source leaf is A9 Green positivity/continuity.
   The polynomial level-set tree is
   [`local-analytic/polynomial-level-boundary-proof-tree.md`](local-analytic/polynomial-level-boundary-proof-tree.md),
   whose leaves are elementary algebra, section nullness, measurability, and
   Fubini rather than a single “real-algebraic” citation.
   The main positive-potential endgame is decomposed in
   [`local-analytic/positive-potential-zero-proof-tree.md`](local-analytic/positive-potential-zero-proof-tree.md),
   which depends on those smaller trees and A7/A4 source leaves.
   The obstruction-to-representation tree is
   [`local-analytic/obstruction-representation-proof-tree.md`](local-analytic/obstruction-representation-proof-tree.md),
   with q.e. maximum-principle and Laurent-coefficient leaves still explicit.
   The complete legacy inventory is
   [`local-analytic/composite-atom-depth-audit.md`](local-analytic/composite-atom-depth-audit.md);
   it shows which composite `proven` atoms still need trees.
   The finite exterior-circle construction now has its own tree at
   [`local-analytic/finite-exterior-circle-proof-tree.md`](local-analytic/finite-exterior-circle-proof-tree.md).
   The whole-measure balayage claim has its source-focused tree at
   [`local-analytic/whole-measure-balayage-proof-tree.md`](local-analytic/whole-measure-balayage-proof-tree.md).
   The Green-level capacity and root-sweeping claims are tracked by
   [`local-analytic/green-level-capacity-proof-tree.md`](local-analytic/green-level-capacity-proof-tree.md)
   and the documented threshold failure; capacity scaling must not be used
   to conceal that gap.
   The ENT-driven separator has its own tree at
   [`local-analytic/universal-separator-proof-tree.md`](local-analytic/universal-separator-proof-tree.md),
   which keeps A1/A2 separate from its local averaging and approximation leaves.
   The finite-energy uniqueness claim has its own tree at
   [`local-analytic/finite-energy-uniqueness-proof-tree.md`](local-analytic/finite-energy-uniqueness-proof-tree.md),
   with fine-topology and energy-positivity leaves still source-dependent.
   The boundary-balayage approximation tree is
   [`local-analytic/boundary-balayage-approximation-proof-tree.md`](local-analytic/boundary-balayage-approximation-proof-tree.md),
   and retains rough-boundary single-layer uniqueness as an explicit blocker.

## Required follow-up

The repository-wide atom metadata pass is complete. Remaining work is
mathematical closure: for every composite `proven` label, close its
depth-first tree leaves before calling it formalization-ready; for every
source-derived label, verify the exact external theorem and its unresolved
convention obligations; and promote only locally proved or precisely verified
imports into Lean. Update
`index/claim-index.md`, `index/source-coverage.md`, and
`index/master-map.md` only when those statuses actually change.

No new PT/ENT interface should be created during this audit. If an atom
cannot be proved from the available mathematics, record the exact blocker in
this crosswalk or an investigation instead.

Outer-boundary root reduction is tracked by
   [`local-analytic/outer-boundary-root-reduction-proof-tree.md`](local-analytic/outer-boundary-root-reduction-proof-tree.md),
   keeping hull topology, capacity, and infimum monotonicity separate.
   The zero-area special case is tracked by
   [`local-analytic/zero-area-hull-proof-tree.md`](local-analytic/zero-area-hull-proof-tree.md).
   The empty-interior special case is tracked by
   [`local-analytic/empty-interior-hull-proof-tree.md`](local-analytic/empty-interior-hull-proof-tree.md),
   and does not discharge the nonempty-interior case.
   The obstruction-deletion route is tracked by
   [`local-analytic/obstruction-deletion-proof-tree.md`](local-analytic/obstruction-deletion-proof-tree.md),
   which makes its dependence on all the smaller analytic trees explicit.
