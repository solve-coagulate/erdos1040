#!/usr/bin/env python3
"""One-time migration of atom Markdown records to YAML front matter."""

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ATOM_DIR = ROOT / "dependency-proofs"
ATOM_ROOTS = [ROOT / "atoms", ATOM_DIR]
REGISTRY = ATOM_DIR / "atom-registry.json"


def status_from_body(text):
    match = re.search(r"^## Status\s+\n\s*`?([^`\n]+?)`?\s*$", text, re.MULTILINE)
    return match.group(1).strip() if match else "unclassified"


def lean_file_from_body(text):
    match = re.search(r"(?:formalization/)[^`\s)\]]+\.lean", text)
    return match.group(0) if match else None


def yaml_string(value):
    return json.dumps(value, ensure_ascii=False)


def main():
    old = json.loads(REGISTRY.read_text()) if REGISTRY.exists() else {"nodes": {}}
    metadata = old.get("nodes", {})
    changed = 0
    paths = [path for root in ATOM_ROOTS for path in root.glob("**/atoms/*.md")]
    paths += list((ROOT / "atoms").glob("*.md"))
    for path in sorted(set(paths)):
        text = path.read_text()
        if text.startswith("---\n"):
            continue
        node_id = path.stem
        status = status_from_body(text)
        extra = metadata.get(node_id, {})
        if path.parent == ROOT / "atoms":
            package = "core"
            kind = "template" if node_id.startswith("_template") else "research"
        else:
            package = path.relative_to(ATOM_DIR).parts[0]
            kind = "structural" if ("proof-tree" in node_id or "blocker" in node_id) else (
                "lean" if status in {"proven", "local-proof"} else "source"
            )
        history = extra.get("history", []) or [{
            "status": status,
            "date": "2026-07-15",
            "observation": "imported from existing Markdown status"
        }]
        fields = [
            "---",
            f"id: {yaml_string(node_id)}",
            f"package: {yaml_string(package)}",
            f"kind: {yaml_string(kind)}",
            f"status: {yaml_string(status)}",
            f"depends_on: {json.dumps(extra.get('depends_on', []))}",
            f"history: {json.dumps(history, ensure_ascii=False)}",
        ]
        lean_file = lean_file_from_body(text)
        if lean_file:
            if lean_file.startswith("formalization/"):
                lean_file = lean_file[len("formalization/"):]
            fields.append(f"lean_file: {yaml_string(lean_file)}")
        fields += ["---", ""]
        path.write_text("\n".join(fields) + text)
        changed += 1
    print(f"migrated {changed} atom records")


if __name__ == "__main__":
    main()
