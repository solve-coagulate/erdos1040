# Bottom-Up Dependency Formalization Handoff

## Decision

The repository should stop treating a large external citation as the atomic
unit of formalization. A citation is provenance for a proof tree, not a proof
atom.

The compiled conditional theorem and its current interface boundary should be
preserved as an integration test. New work on the difficult mathematics should
proceed independently, from human-readable proof atoms down to Mathlib-level
facts, and only then be migrated into the main theorem.

## No-new-interface rule

The existing PT1/PT2/PT3/ENT interfaces are frozen historical boundaries for
the conditional theorem. Do not create new external Lean interfaces, enlarge
existing records, or write adapters around an unproved citation as a way of
making progress.

For a new dependency, first write and check the human proof atom. If a needed
atom is cited externally, recover the exact source statement and decompose it
into smaller human atoms; do not treat an opaque verified import as the
endpoint. Write Lean only once the selected atom is genuinely local and its
children are available in the repository. If the source or its proof cannot
yet be recovered, record the exact blocker as `source-needed-for-decomposition`,
`blocked`, or an open question. Do not encode the blocker as another
interface.

The working rule is:

```text
source citation or imported theorem
  -> recover exact statement and definitions
  -> recursively decompose its proof into human atoms
  -> locally provable leaf with available mathematics?
       yes: formalize that leaf bottom-up in Lean
       no: record the exact source-recovery or mathematical blocker
```

The current conditional theorem remains useful as a frozen regression artifact
only. It must not dictate further interface construction.

This responds to a process problem identified during review: much recent work
improved Lean interfaces, adapters, staging modules, and axiom audits, but did
not always expose the bottom-up proof structure needed to formalize PT1, PT2,
PT3, and ENT themselves. That work is valuable, but it is not completion of
the source mathematics.

## Current result and boundary

The repository has a Lean-checked local deduction of the capacity-one result
from four explicit interfaces:

- PT1: equilibrium measure, capacity, filled hull, and Green theory;
- PT2: exterior harmonic measure and one-pole balayage;
- PT3: the shared polar-set predicate and polar-nullness;
- ENT: the entire-function separator.

There is no PT4. The four labels mean three potential-theory packages plus the
entire-function package.

These are not global Lean axioms. They are explicit records passed to the
conditional theorem, which is the correct packaging for an integration test.
They are nevertheless mathematical assumptions until their fields are rebuilt
from atomized local proofs. A source theorem may be used as provenance while
decomposing it, but an opaque imported theorem is not completion evidence.

## Proof-tree rule

For every remaining external item, use this chain:

```text
published source or proposed source theorem
  -> exact source statement and convention audit
  -> human proof decomposition
  -> reusable human proof atoms
  -> Lean declarations for those atoms
  -> bottom-up Lean proof of the dependency package
  -> integration into the conditional theorem
```

An atom must not consist only of “this follows from Saff/Ransford/KLR.” It
must contain a local proof, recursively identify smaller proof atoms, or be
marked explicitly as a source-recovery blocker. Each atom records:

1. exact statement and quantifiers;
2. definitions, signs, normalizations, and domain hypotheses;
3. the human proof or precise external theorem still required;
4. dependencies on other atoms;
5. the intended Lean declaration or file;
6. status: `proven`, `needs-check`, `source-needed-for-decomposition`, `blocked`, or
   `superseded`;
7. an acceptance test, such as a special case, normalization check, or
   `#print axioms` result.

A Lean type-check of an interface or adapter is not evidence that its cited
source theorem has been proved.

## Staging-file policy

The existing `.lean.draft` files are compiler-checked staging modules outside
the normal Lake import graph. They are useful experiments and audit surfaces,
but their quantity makes them look like production mathematics. Keep the
current files for provenance and regression checks; do not add another layer
of interface drafts until a proof atom or source obligation requires it.

Future staging should be visibly grouped by dependency and should state on
the first page whether it contains a local proof, a source contract, an
adapter, or an audit-only declaration. The main theorem must continue to
import only completed mathematics and explicit conditional interfaces.

## Recommended dependency workspaces

Use one package per mathematical dependency, with shared conversion work kept
separate:

```text
dependency-proofs/
  ENT/       A1 separator existence; A2 positive divergence
  PT3/       A3 subharmonic API; A4 polar area; A5 polar union
  PT1/       A6 filled-hull capacity; A7 equilibrium/Frostman; A9 Green theory
  PT2/       A11 harmonic measure; A12 balayage; A13 common exceptional set
  shared/    A10 potential conversion; A14 atomlessness; A15 polar convention
  fallback/  A8 filled-hull continuation
```

The exact directory migration can be gradual. Existing package files should
be reused rather than rewritten merely for naming. The important change is
that each A-item gets a proof record and dependency graph before more Lean
adapter code is added.

The `atoms/` directory remains the canonical library of durable claims. An
A-item that is reusable outside its package should have an atom there, but the
atom should link to the package proof and Lean file rather than duplicate a
long source audit. A source citation alone is provenance, not `proven` status.

For example, `atoms/area-transfer.md` contains a valid elementary argument and
has a corresponding local Lean proof, so its evidence should point directly
to [`formalization/Formalization/EHP/AreaTransfer.lean`](../formalization/Formalization/EHP/AreaTransfer.lean)
and the detailed investigation. “Long LaTeX note” is useful historical
provenance but is not sufficient proof evidence. Apply the same cleanup to
older atoms whose source sections point only to the raw note or review PDF.

This is a concrete follow-up task, not merely a style preference:

The current A-item crosswalk is [`dependency-proofs/atom-source-status-audit.md`](../dependency-proofs/atom-source-status-audit.md).

1. audit every non-template file in `atoms/`;
2. assign an evidence type (`local-proof`, `source-derived`,
   `conditional-assembly`, `historical`, or `failed-route`);
3. make the status agree with the evidence (`proven` only for a supplied
   local proof and successful narrow Lean check; otherwise use `needs-check`,
   `source-needed-for-decomposition`, `tentative`, `open`, `failed`, or
   `superseded`);
4. replace bibliography-only source descriptions with direct links to the
   human proof, investigation, Lean declaration, or exact external theorem;
5. update `index/claim-index.md`, `index/source-coverage.md`, and
   `index/master-map.md` whenever an atom’s status or evidence changes;
6. identify duplicate, obsolete, or raw-note-derived atoms that should be
   retained only for provenance.

The same audit should check that every substantial lemma named in
`paper/main.tex` has either a proof later in the paper, a clearly named
external input, or an explicit unresolved status. A roadmap lemma appearing
before its later proof is acceptable exposition, but a reader must not have
to infer whether it was proved or imported.

## A-item classification

The A-register contains fifteen labels, but they are not fifteen equally
independent theorems:

| Items | Role |
|---|---|
| A1 | genuine ENT source existence obligation |
| A2 | local consequence of the ENT asymptotic; nearly discharged |
| A3 | genuine PT3 subharmonic/source theory obligation |
| A4–A5 | local PT3 consequences once A3 is available |
| A6 | PT1 geometry and capacity-invariance package |
| A7 | equilibrium measure and Frostman identity |
| A8 | fallback continuation route; not active in the current proof |
| A9 | Green-domain positivity, continuity, and normalization |
| A10 | shared extended-real/logarithmic Bochner conversion |
| A11 | PT2 harmonic measure and support |
| A12 | PT2 one-pole balayage identity |
| A13 | PT2 common exceptional-set and finiteness package |
| A14 | atomlessness/null mass at logarithmic singularities |
| A15 | source/project polarity and q.e. convention matching |

The current staging work has locally checked substantial portions of A2,
A4–A5, A6, A10, A13, and the finite-superposition parts of PT2. This does
not remove the source obligations on which those deductions depend. No Saff,
Saff–Totik, Ransford, or KLR result has become a verified Lean import merely
because an adapter compiles.

## Recommended order

1. Freeze the current conditional theorem and run it only as an integration
   regression test.
2. Do not add new Lean interfaces or widen existing external records.
3. Start with PT3, because its source surface is comparatively isolated and
   its local consequences feed PT1 and PT2.
4. Prove the concrete subharmonic atoms: local extended-real integrability,
   addition of witnesses, and the logarithmic singleton witness.
5. Promote the resulting polar-area and finite-union theorems into PT3.
6. Develop A10, A14, and A15 as local shared proofs rather than hiding
   them inside PT1/PT2 adapters.
7. Develop PT1 from filled-hull geometry through capacity invariance,
   equilibrium/Frostman theory, and Green normalization.
8. Develop PT2 from harmonic measure through the one-pole identity and the
   common exceptional-set conditions.
9. Treat ENT separately: isolate the actual KLR/NPS construction, then prove
   the elementary asymptotic and separator consequences locally.
10. Only after a package has a completed human proof and corresponding Lean
   atoms should it be migrated into the main theorem boundary.

At every stage, record a blocker if a source theorem does not imply the exact
statement required. Do not repair a mismatch by widening an interface without
recording the mathematical reason.

## What counts as progress

Report these achievements separately:

- source located and cited;
- source statement matched to project conventions;
- human proof written;
- local elementary lemma proved;
- Lean atom compiled without project axioms or `sorryAx`;
- source theorem fully decomposed into proof atoms and those atoms proved in
  Lean;
- dependency package integrated into the main theorem.

The current repository has achieved many local-lemma and integration
milestones. It has not achieved the source-theorem or unconditional-package
milestones for the deepest potential-theory inputs.

## Feasibility assessment

This is achievable as a staged research and formalization programme, but it is
not merely a matter of adding syntax around the existing interfaces. The
remaining work may require a substantial new planar potential-theory library:
extended-real subharmonic functions, logarithmic capacity, equilibrium
measures, Green functions, balayage, and quasi-everywhere conventions.

The right near-term objective is therefore not “finish the theorem.” It is:

> Build and audit one complete dependency proof tree, beginning with PT3,
> from source statement through human atoms to Lean declarations.

That pilot will reveal whether an obstacle is a missing Mathlib theorem, a
manageable local development, or a flaw or mismatch in the candidate human
proof. All three outcomes are useful research results.

## Efficiency lesson

The project has spent substantial effort on real Lean proofs, but also on
syntax, interface wiring, refactoring, staging compilation, and axiom audits.
Those checks protect the boundary; they do not reduce the deep mathematical
surface by themselves. Future work should prefer one complete proof tree over
another broad interface refactor. A task is not complete when its adapter
compiles; it is complete when the underlying human atom and its Lean proof (or
precise irreducible source obligation) are recorded.
