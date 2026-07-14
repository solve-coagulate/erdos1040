# Research prompts

These prompts delegate bounded research tasks while keeping mathematical
authority in the repository. An agent's response is research output, not a
proof or a status change. A human maintainer must check the cited source,
promote durable claims into `dependency-proofs/` or `atoms/`, and update the
status ledger.

The main research prompt is
[`decompose-external-proof.md`](decompose-external-proof.md). It is used when
an external dependency still needs recursive source decomposition.

For incremental implementation, use the repository-local `$proof-loop` skill.
The thin invocation template is [`one-proof-loop.md`](one-proof-loop.md):
select one dependency and let the skill write and narrowly verify one atom.
