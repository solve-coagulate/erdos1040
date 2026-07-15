#!/usr/bin/env python3
"""Synchronize machine dependency IDs into explicit Obsidian wikilinks."""

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
START = "<!-- atom-query:graph-dependencies:start -->"
END = "<!-- atom-query:graph-dependencies:end -->"


def value(raw):
    try:
        return json.loads(raw.strip())
    except json.JSONDecodeError:
        return raw.strip().strip('"\'')


def records():
    result = {}
    paths = set(ROOT.glob("atoms/*.md")) | set(ROOT.glob("dependency-proofs/**/atoms/*.md"))
    for path in paths:
        text = path.read_text()
        if not text.startswith("---\n"):
            continue
        end = text.find("\n---\n", 4)
        if end < 0:
            continue
        fields = {}
        for line in text[4:end].splitlines():
            if ":" in line:
                key, raw = line.split(":", 1)
                fields[key.strip()] = value(raw)
        if fields.get("id"):
            result[fields["id"]] = (path, fields.get("depends_on", []))
    return result


def main():
    nodes = records()
    changed = 0
    for atom_id, (path, dependencies) in nodes.items():
        text = path.read_text()
        start = text.find(START)
        if start >= 0:
            end = text.find(END, start)
            if end >= 0:
                end += len(END)
                text = text[:start] + text[end:]
        if dependencies:
            lines = [START, "", "## Graph dependencies", ""]
            for dependency in dependencies:
                target = nodes.get(dependency, (None,))[0]
                if target is None:
                    lines.append(f"- `{dependency}` *(missing atom file)*")
                else:
                    rel = target.relative_to(ROOT).as_posix()
                    lines.append(f"- [[{rel}|{dependency}]]")
            lines += ["", END, ""]
            marker = text.find("\n---\n", 4) + len("\n---\n")
            text = text[:marker] + "\n".join(lines) + text[marker:]
        if text != path.read_text():
            path.write_text(text)
            changed += 1
    print(f"synchronized links in {changed} atom records")


if __name__ == "__main__":
    main()
