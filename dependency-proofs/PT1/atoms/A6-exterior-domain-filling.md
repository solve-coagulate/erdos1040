---
id: "A6-exterior-domain-filling"
package: "PT1"
kind: "source"
status: "source-required"
depends_on: ["A6-planar-component-theorem"]
history: [{"status": "source-required", "date": "2026-07-15", "observation": "created by the A6-capacity-invariance decomposition"}, {"status": "source-required", "date": "2026-07-16", "observation": "rewired to the explicit planar-component source leaf to avoid a cycle through A6-filled-hull-geometry"}]
source: "PT1 filled-hull geometry; Saff Definition 1.8/Theorem 1.9 outer-boundary notation"
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT1/atoms/A6-planar-component-theorem.md|A6-planar-component-theorem]]

<!-- atom-query:graph-dependencies:end -->

# A6 child: filling preserves the exterior domain

## Statement

For compact `K ⊆ ℂ`, let `H(K)` be the complement of the selected unbounded
component of `ℂ \\ K`. Prove that the selected exterior component used for `K`
is the same as the one used for `H(K)`. Consequently

```text
frontier(exterior K) = frontier(exterior H(K)).
```

The statement must use the project's definition of `exterior`, not merely
rename two connected components informally.

## Dependencies

- `A6-filled-hull-geometry` for existence, uniqueness, and outside-disk facts;
- the exact source definition of outer boundary as the frontier of the
  unbounded complementary component.

## Source obligation and status history

The archived Saff discussion after Theorem 1.9 supplies the outer-boundary
language but does not prove this project-specific component identification.
Recover the planar topology theorem or give the direct component argument,
then record the equality with all compactness hypotheses. Status remains
`source-required` until that argument is sourced or proved.
