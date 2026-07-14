# PT3 polar-nullness definition and proof draft

## Status

needs-check: the human proof is standard once the subharmonic-function
library is fixed, but the current mathlib checkout has no ready-made
logarithmic-potential Subharmonic API. This is a formalization dependency,
not a reason to weaken the predicate.

## Definition to audit

Use the classical definition: Polar(S) means that there exists a subharmonic
u with values in the extended reals, not identically minus infinity, such
that S is contained in the minus-infinity locus of u. The extended-real
codomain and the non-identically-minus-infinity clause are essential.

A predicate such as S = empty would prove area-nullness but would not match
the exceptional sets in PT1 or PT2.

## Complete human proof of area-nullness

Assume Polar(S), witnessed by u. A subharmonic function which is not
identically minus infinity is locally integrable in planar Lebesgue measure.
On every compact disk D, u is therefore finite almost everywhere. Hence

    area({z in D | u(z) = -infinity}) = 0.

Indeed, positive area of this set would make the negative part nonintegrable,
contradicting local integrability. Since S is contained in that level set and
the plane is a countable union of compact disks, area(S) = 0.

## Finite-union closure

If S and T are polar, choose nontrivial subharmonic witnesses u and v. Their
sum is subharmonic once a common point where both are finite is exhibited; the
local-integrability/finite-a.e. theorem supplies such a point. The set S union
T lies in the minus-infinity locus of u+v. The proof must preserve the
non-identically-minus-infinity condition.

Finite-union closure is a shared PT3 consequence because the main PT2 proof
uses it to combine finitely many one-pole exceptional sets. PT3 supplies the
shared predicate and the area-null theorem; PT2 must not carry a duplicate
opaque finite-union input.

## Singleton witness for A14

For every `a ∈ ℂ`, define the extended-real function

```text
u_a(z) = -∞                         if z=a,
        log |z-a|                   otherwise.
```

The standard logarithmic-kernel lemma says that `u_a` is subharmonic on the
plane in the extended-real sense and never takes `+∞`. It is not identically
`-∞`, since `u_a(a+1)=0`. Its `-∞` locus contains `{a}` (indeed it equals
`{a}`), so `{a}` is polar. This is a local PT3 theorem and therefore removes
the singleton-polar assertion from the harmonic-measure source contract; the
remaining A14 input is only polar-set invisibility of the source measure.

## Lean work packages

1. Close the A3 local-integrability proof tree, including its negative-part
   theorem.
2. Close the A3 addition tree, including endpoint arithmetic and circle-mean
   addition.
3. Close the logarithmic singleton witness using the extended-real kernel.
4. Prove the minus-infinity level set is null and lift disk-local nullness to
   the plane by countable exhaustion.
5. Derive finite-union closure from A3 addition; do not introduce a duplicate
   PT2 contract.

Until these are complete, ExternalInputs.PT3 must remain an explicit
interface. No degenerate predicate or global axiom is an acceptable
implementation.
