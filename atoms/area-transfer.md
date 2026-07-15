---
id: "area-transfer"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
lean_file: "formalization/Formalization/EHP/AreaTransfer.lean"
---
# Area Transfer from Potential Convergence

## Status

proven

## Evidence type

`local-proof`: the human inclusion/Chebyshev argument and checked local Lean
declaration are both recorded in the source section below.

## Statement

If `v_N -> v` in `L^1(D)` on a finite-area domain `D` and
`area({v<=t})<eta` for some `t>0`, then

`area({v_N<=0})<=eta+(1/t)||v_N-v||_(L^1(D))`

for all sufficiently large `N`.

## Source

- Historical provenance: the long LaTeX note (see
  [`index/source-bibliography.md`](../index/source-bibliography.md)).
- Human proof: the two-set inclusion and Chebyshev estimate written below.
- Lean proof: [`AreaTransfer.lean`](../formalization/Formalization/EHP/AreaTransfer.lean).
- Detailed proof trail: [`2026-07-12-lean-empirical-strong-law.md`](../investigations/2026-07-12-lean-empirical-strong-law.md).

The source note is provenance only. The `proven` status is justified by the
local argument and checked Lean declaration, not by the citation.

## Dependencies

- Chebyshev inequality
- basic measure estimates

## Notes

Indeed,

`{v_N<=0} subset {v<=t} union {|v_N-v|>=t}`.

Apply Chebyshev's inequality to the second set.  This is the cleanest of the
analytic lemmas and has no pointwise-convergence requirement.
