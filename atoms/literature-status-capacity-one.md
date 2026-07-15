---
id: "literature-status-capacity-one"
package: "core"
kind: "research"
status: "reference"
depends_on: []
history: [{"status": "reference", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Literature Status of the Arbitrary Capacity-One Case

## Status

reference

## Evidence type

`source-audit`: literature-status record, not a proof of the capacity-one
theorem.

## Statement

As of 2026-07-10, the arbitrary-compact capacity-one assertion

`cap(K)=1 implies mu(K)=0`

is not established by the current cited literature.

The arXiv abstract of Krishnapur--Lundberg--Ramachandran (2025) says that the
minimal area tends to zero for a compact set `K` of unit capacity. The body
does not prove that general statement: Theorem 6 assumes that `K` is the
closure of a bounded open set with `C^2`-smooth boundary, and the authors
later explicitly restate that its scope is only smooth-enough compact sets.

Ghosh--Ramachandran (2026), which proves the unrestricted `cap(K)>1` case,
explicitly says that the general capacity-one case remains open.

## Sources

- M. Krishnapur, E. Lundberg, and K. Ramachandran, *On the area of polynomial
  lemniscates*, arXiv:2503.18270 (2025): abstract; Theorem 6; its proof; and
  the scope statement immediately before Proposition 14.
- S. Ghosh and K. Ramachandran, *A note on the Erdős minimal area problem*,
  arXiv:2604.03036 (2026), Introduction, paragraph citing Theorem 6.

## Notes

The abstract/body discrepancy is material. Do not cite the abstract's broad
wording as a proof of the arbitrary compact case. The formal theorem and the
independent later paper agree that only the smooth boundary case is covered
by that result.

Full source check: [`investigations/2026-07-10-current-literature-status-audit.md`](../investigations/2026-07-10-current-literature-status-audit.md).

This is a statement about literature scope only. The present library now has
an independent proof via
[`atoms/external-circle-capacity-one-theorem.md`](external-circle-capacity-one-theorem.md).
