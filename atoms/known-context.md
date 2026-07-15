---
id: "known-context"
package: "core"
kind: "research"
status: "reference"
depends_on: []
history: [{"status": "reference", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Known Context

## Status

reference

## Evidence type

`reference`: literature/context summary; individual claims require the
listed paper records rather than this page alone.

## Content

- Erdős Problem #1040 asks whether `mu(F)` is determined by transfinite diameter and whether `mu(F)=0` whenever transfinite diameter is at least one.
- The source note cites a negative answer to the stronger claim that capacity alone determines `mu(F)`.
- Ghosh--Ramachandran (2026) prove the compact `cap(K)>1` case with an
  exponential degree-wise upper bound and explicitly state that the general
  `cap(K)=1` case remains open. The strict inequality theorem is recorded in
  [`atoms/strict-capacity-theorem.md`](strict-capacity-theorem.md).
- Krishnapur, Lundberg, and Ramachandran (2025) prove the capacity-one
  conclusion when `K` is the closure of a bounded open set with `C^2`-smooth
  boundary. This does not cover arbitrary compact sets, notwithstanding an
  overbroad sentence in that paper's arXiv abstract; see
  [`atoms/literature-status-capacity-one.md`](literature-status-capacity-one.md).

## Source

- Source: long LaTeX note (see `index/source-bibliography.md`)

## Notes

This page records the background framing of the problem.  The smooth-case
result is isolated with its hypotheses and proof route in
[`atoms/smooth-capacity-one-theorem.md`](smooth-capacity-one-theorem.md).
The arbitrary compact theorem is now independently proved in this library by
[`atoms/external-circle-capacity-one-theorem.md`](external-circle-capacity-one-theorem.md);
the literature-status record concerns only what the cited papers establish.
