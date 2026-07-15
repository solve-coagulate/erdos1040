# Investigations

This directory stores the chronological research record for the core EHP proof
candidate. Unlike `atoms/`, an investigation may contain incomplete reasoning,
discarded calculations, and alternative branches. It exists so that useful
work is not lost and failed work is not silently repeated.

## Create an Investigation

Create one file per substantive attempt from [`_template.md`](_template.md), using the filename `YYYY-MM-DD-short-slug.md`. Continue the same file while pursuing the same question; create a new file when the target proposition changes.

Before starting, read [`index/research-agenda.md`](../index/research-agenda.md) and the linked library pages. Record only one primary question per investigation.

The active work queue is now the dependency proof packages. If the work is
about a specific dependency package, write the investigation under
`dependency-proofs/<package>/investigations/` instead. Do not place
dependency-local work in the top-level folder.

Use the top-level `investigations/` directory only for repository-wide EHP
research, synthesis, or historical records that are not specific to one
dependency package.

## Promotion Rules

At a stopping point, add a `Promotion decision` section to the investigation.

- A reusable statement with fixed hypotheses and conclusion goes to `atoms/`, with a status that reflects its evidence.
- A route invalidated by a specific flaw goes to `failed-approaches/`, with the flaw and its consequence stated explicitly.
- An unresolved exact proposition goes to `open-questions/`.
- A route-level plan or comparison goes to `strategies/`.
- If no durable result exists, retain the investigation as `inconclusive` and state the exact blocker and the next useful test.

An investigation does not make a claim established. A promotion must link back to the investigation and declare whether it is an observation, conjecture, tentative argument, or reviewed result.

## Research Record Standards

- Separate assumptions, deductions, and unsupported hopes.
- Cite the relevant library pages rather than copying large raw passages.
- Record counterexamples, edge cases, and sign/normalization ambiguities as soon as they appear.
- Do not delete a failed line of reasoning; summarize it in `failed-approaches/` when it is broadly reusable.
