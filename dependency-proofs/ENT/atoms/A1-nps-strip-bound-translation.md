---
id: "A1-nps-strip-bound-translation"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-transform-bounded-source", "A1-nps-entirety-assembly"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the exact source region and project strip-bound obligation"}]
source: "KLR paragraph immediately before equation (7), compared with NPS §6.1"
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-transform-bounded-source.md|A1-cauchy-transform-bounded-source]]
- [[dependency-proofs/ENT/atoms/A1-nps-entirety-assembly.md|A1-nps-entirety-assembly]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: strip-bound translation

## Statement

The source estimate to be transferred is a uniform finite bound for the
assembled function `E` on the unbounded region

```text
Re z > 0  and  |Im z| ≥ π/2.
```

Thus there must exist a single finite `c₁ ≥ 0` such that
`‖E(z)‖ ≤ c₁` throughout that region. The strict half-plane condition and
the non-strict boundary condition are part of the target interface and may
not be silently replaced by a compact or open strip.

## Human proof decomposition

On the vertical transition layer, `cos(Im ζ) ≤ -1/2`, so the leading factor
`|exp(exp ζ)|` has the double-exponential decay recorded in
`A1-layer-majorant-source`. The bounded Cauchy transform then supplies a
uniform remainder bound. On the target region the cutoff term vanishes (or
is controlled by the source cutoff support), giving the claimed constant.
Any translation from NPS's notation must explicitly preserve the lines
`Re z = 0` and `|Im z| = π/2`.

## Remaining children

- the uniform transform bound and the cutoff support calculation;
- the exact source estimate on the full unbounded region;
- verification of strict/non-strict boundary conventions;
- nonnegativity of `c₁`, obtained by replacing a finite bound with its maximum
  with zero if necessary.

## Source correspondence and status

This expands the KLR contract clause and identifies the translation burden
left by the NPS attribution. Lean is not yet appropriate because the source
construction and its global strip estimate remain external.
