---
name: atom-status-html
description: Refresh the atom audit JSON and render dependency-proofs/audit/status.html from the repository proof graph.
---

# Atom Status HTML

Use this skill when you need the repository's audit page regenerated from atom
front matter.

## Workflow

1. From the repository root, refresh the audit report:

```sh
python3 scripts/atom-query.py audit --report dependency-proofs/audit/latest-audit.json
```

2. Render the HTML status page from that report:

```sh
python3 scripts/atom-status.py --output dependency-proofs/audit/status.html
```

## Scope

- Use the same `--scope` or `--root` arguments on `scripts/atom-status.py`
  when you want a filtered HTML view.
- Do not edit `dependency-proofs/audit/status.html` by hand.
- If atom metadata changed, rerun the audit step before rendering HTML.

