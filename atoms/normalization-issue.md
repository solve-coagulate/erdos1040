---
id: "normalization-issue"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Normalization Issue

## Status

proven

## Evidence type

`local-proof`: this is only positive-scalar order arithmetic. Its convergence
context is a dependency of the surrounding theorem, not part of the set
equality itself.

## Content

If `M_N>0` and `(1/M_N)log|P_N|` converges in `L^1` to a potential `U^tau`,
then the normalization does not alter the unit sublevel set:

`{log|P_N|<=0}={(1/M_N)log|P_N|<=0}`.

Thus the proven area-transfer lemma applies directly to the normalized
potentials and yields the required estimate for the monic polynomials.

## Source

- Source: long LaTeX note (see `index/source-bibliography.md`)

## Notes

The only required facts are `M_N>0` and the local `L^1` convergence in
[`atoms/root-counting-approximation.md`](root-counting-approximation.md).
No pointwise convergence or additional scaling argument is needed.
