# Four-Interface Conditional Capacity-One Draft

## Status

in-progress

## Objective

Produce a conditional Lean theorem whose only unformalized mathematical
inputs are the four externally sourced interfaces:

1. PT1: equilibrium measure and Green theory;
2. PT2: exterior harmonic-measure balayage;
3. PT3: polar sets have zero planar area;
4. ENT: the entire separator function.

The capacity-one proof itself must derive the separator certificate, the
finite exterior-circle realization, the positive-potential estimate, and the
finite-root conclusion from those four inputs plus locally proved elementary
analysis.

## Boundary rule

`CapacityOneStageImplementation` is not part of the final conditional theorem
boundary. It is a temporary compiler scaffold and must disappear from the
final theorem statement. Likewise, `CapacityGeometry` and
`PolynomialLevelBoundary.Theorems` may not remain as unexamined extra theorem
inputs. They must either be concrete definitions with local proofs or be
absorbed into the exact PT1 vocabulary where they are genuinely part of the
external potential-theory theorem.

The final dependency graph is intended to be:

```text
PT1 ───────────────┐
PT2 ───────────────┤
PT3 ───────────────┼─> local separator/circle/positivity/root proofs
ENT ───────────────┘                         │
                                             v
                                  strictLemniscateInfimum = 0
```

The existing `LogKernel`, `RootPolynomial`, `EmpiricalRoots`, and
`AreaTransfer` results remain local proved infrastructure, not external
assumptions.

## Draft proof chain

The intended source-level proof order is:

1. Define the filled hull and capacity convention used by the target. Prove
   the compact/hull facts needed by the argument and the outer-boundary root
   reduction.
2. From ENT and PT1, prove the universal separator lemma. The output is a
   polynomial `P` with zero constant coefficient and a positive threshold `t`
   whose centered real part has a small sublevel set on the filled hull.
3. From the coefficients of `P`, prove the finite Fourier identity on a circle
   exterior to the filled hull. Add a positive constant density, partition the
   circle, and obtain finitely many exterior poles and positive weights.
4. Apply PT2 at each pole. Use its q.e. identity and PT3 to prove that the
   finite balayage measure is supported on `K` and has a positive potential
   outside a set of arbitrarily small planar area.
5. Normalize and augment the positive measure using the equilibrium measure
   and the exterior buffer. Prove the finite-disk sublevel estimate.
6. Normalize the measure to a probability measure and apply the already
   compiled Banach-valued strong law to obtain a finite repeated-root family.
   Prove the `Lp`/scalar identifications needed for the root polynomial and
   the area-transfer estimate.
7. Use the zero-area polynomial level boundary theorem, proved locally, to
   convert the closed sublevel estimate to the strict lemniscate functional.
8. Apply the already proved nonnegative-infimum/arbitrary-smallness lemma.

## Required interface corrections before code assembly

The current overlay has several temporary abstractions that must be corrected
in the draft:

- `logPotential` must not use `Real.log 0 = 0` as a pointwise replacement for
  the extended-real logarithmic potential. The local `L1` kernel may remain
  real-valued, but the PT1/PT2 interface must state the correct a.e./q.e.
  interpretation and the conversion lemmas must be explicit.
- PT1 must expose the exact capacity-one normalization, filled-hull relation,
  exterior Green domain, and equilibrium-potential identities used by the
  proof. These are not independent global oracles.
- PT2 must expose the exterior-pole hypotheses, probability/support facts,
  and q.e. identity in the same normalization used by the Fourier identity.
- PT3 must own the polar predicate vocabulary or use a concrete local
  definition; a standalone untracked `IsPolar` axiom is not acceptable as a
  fifth hidden dependency.
- ENT must be used to construct the separator rather than merely appearing as
  a field beside a preconstructed `SeparatorCertificate`.
- The exterior-circle stage must derive its potential approximation from the
  Fourier calculation and PT2, rather than storing that approximation as a
  witness field.
- The root stage must derive its certificate from the strong-law/root-counting
  results and the positive-potential measure, rather than taking the whole
  `RootAreaTransferCertificate` as an input.

## Compiler policy for this pass

This file records the uncompiled full draft boundary requested on 2026-07-12.
The next source edit should implement the chain above in the Lean modules
without running the compiler until the draft has been written end to end.
After that single draft pass, run the repository-local build and repair only
technical elaboration errors while preserving the four-interface boundary.
