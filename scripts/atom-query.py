#!/usr/bin/env python3
"""Query the proof graph stored in atom Markdown front matter."""

import argparse
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ATOM_ROOTS = [ROOT / "atoms", ROOT / "dependency-proofs"]


def front_matter(path: Path):
    text = path.read_text()
    if not text.startswith("---\n"):
        return None
    end = text.find("\n---\n", 4)
    if end < 0:
        return None
    values = {}
    for line in text[4:end].splitlines():
        if not line.strip() or ":" not in line:
            continue
        key, value = line.split(":", 1)
        value = value.strip()
        try:
            values[key.strip()] = json.loads(value)
        except json.JSONDecodeError:
            values[key.strip()] = value.strip('"\'')
    return values


def legacy_status(path: Path) -> str:
    match = re.search(r"^## Status\s+\n\s*`([^`]+)`", path.read_text(), re.MULTILINE)
    return match.group(1) if match else "unclassified"


def body_status(path: Path) -> str:
    match = re.search(r"^## Status\s+\n\s*`([^`]+)`", path.read_text(), re.MULTILINE)
    return match.group(1) if match else None


def discover():
    nodes = {}
    paths = [path for root in ATOM_ROOTS for path in root.glob("**/atoms/*.md")]
    paths += list((ROOT / "atoms").glob("*.md"))
    for path in sorted(set(paths)):
        node_id = path.stem
        rel = path.relative_to(ROOT).as_posix()
        extra = front_matter(path) or {}
        status = extra.get("status", body_status(path))
        record = {
            "id": extra.get("id", node_id),
            "path": rel,
            "package": extra.get("package", "unclassified"),
            "kind": extra.get("kind", "unclassified"),
            "status": status,
            "body_status": body_status(path),
            "depends_on": extra.get("depends_on", []),
            "history": extra.get("history", []),
            "lean_file": extra.get("lean_file"),
            "has_graph_links": all(
                re.search(r"\[\[[^\]]+\|" + re.escape(dependency) + r"\]\]", path.read_text())
                for dependency in extra.get("depends_on", [])
            ),
            "has_source_section": bool(re.search(r"^## .*source.*$", path.read_text(), re.MULTILINE | re.IGNORECASE))
            or bool(re.search(r"\bSource(?:s)?\s*:", path.read_text()))
            or bool(re.search(r"\b(?:NPS|KLR)\b", path.read_text())),
        }
        nodes[record["id"]] = record
    return nodes


def ready(nodes):
    proven = {n["id"] for n in nodes.values() if n["status"] == "proven"}
    return [
        n for n in nodes.values()
        if n["kind"] in {"lean", "source"}
        and n["status"] not in {"proven", "superseded"}
        and set(n["depends_on"]).issubset(proven)
    ]


def reachable_depths(nodes, root_id):
    """Return minimum dependency depth for nodes reachable from root_id."""
    depths = {}
    if root_id not in nodes:
        return depths
    frontier = [root_id]
    depths[root_id] = 0
    while frontier:
        node_id = frontier.pop(0)
        for dependency in nodes[node_id]["depends_on"]:
            if dependency not in nodes:
                continue
            candidate = depths[node_id] + 1
            if dependency not in depths or candidate < depths[dependency]:
                depths[dependency] = candidate
                frontier.append(dependency)
    return depths


def annotate_depths(nodes, root_id):
    depths = reachable_depths(nodes, root_id)
    annotated = []
    for node in nodes.values():
        record = dict(node)
        record["depth"] = depths.get(node["id"])
        record["in_root_tree"] = node["id"] in depths
        annotated.append(record)
    return annotated


def bfs_frontier(nodes, root_id):
    """Return the first unresolved, undecomposed layer below a root."""
    depths = reachable_depths(nodes, root_id)
    candidates = []
    for node_id, depth in depths.items():
        node = nodes[node_id]
        if node["status"] in {"proven", "superseded"}:
            continue
        # A non-leaf atom has already been decomposed for BFS purposes. Its
        # children are scheduled at the next depth.
        if node["depends_on"]:
            continue
        record = dict(node)
        record["depth"] = depth
        record["in_root_tree"] = True
        candidates.append(record)
    if not candidates:
        return []
    minimum = min(node["depth"] for node in candidates)
    return sorted((node for node in candidates if node["depth"] == minimum),
                  key=lambda node: node["id"])


def bfs_tree(nodes, root_id):
    depths = reachable_depths(nodes, root_id)
    return sorted(
        [dict(nodes[node_id], depth=depth, in_root_tree=True)
         for node_id, depth in depths.items()],
        key=lambda node: (node["depth"], node["id"]),
    )


def suggestions(nodes, root_id):
    """Rank the current BFS frontier and other dependency-ready work."""
    depths = reachable_depths(nodes, root_id)
    frontier_ids = {node["id"] for node in bfs_frontier(nodes, root_id)}
    result = []
    for node in ready(nodes):
        if node["id"] not in nodes:
            continue
        record = dict(node)
        record["depth"] = depths.get(node["id"])
        record["in_root_tree"] = node["id"] in depths
        record["suggestion"] = "frontier" if node["id"] in frontier_ids else "ready-leaf"
        record["reason"] = (
            "lowest unresolved undecomposed root layer"
            if node["id"] in frontier_ids
            else "dependencies are proven; deeper opportunistic work"
        )
        result.append(record)
    return sorted(result, key=lambda node: (
        0 if node["suggestion"] == "frontier" else 1,
        node["depth"] if node["depth"] is not None else 10**9,
        node["id"],
    ))


def find_cycles(nodes):
    cycles = []
    visiting = []
    active = set()

    def visit(node_id):
        if node_id in active:
            cycles.append(visiting[visiting.index(node_id):] + [node_id])
            return
        if node_id in visited:
            return
        visited.add(node_id)
        active.add(node_id)
        visiting.append(node_id)
        for dependency in nodes[node_id]["depends_on"]:
            if dependency in nodes:
                visit(dependency)
        visiting.pop()
        active.remove(node_id)

    visited = set()
    for node_id in nodes:
        visit(node_id)
    return cycles


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("query", choices=["list", "ready", "frontier", "suggestions", "tree", "proven-lean", "dependents", "history", "verify", "audit"])
    parser.add_argument("node", nargs="?")
    parser.add_argument("--status")
    parser.add_argument("--scope", help="path fragment, such as ENT or PT3")
    parser.add_argument("--root", default="EHP-capacity-one",
                        help="root atom for frontier/tree queries")
    parser.add_argument("--json", action="store_true")
    parser.add_argument("--verify-lean", action="store_true",
                        help="narrow-check every proven Lean atom during audit")
    parser.add_argument("--report", help="write an incremental JSON audit report")
    args = parser.parse_args()
    nodes = discover()
    if args.scope:
        nodes = {k: v for k, v in nodes.items() if args.scope in v["path"]}

    if args.query == "list":
        result = annotate_depths(nodes, args.root)
        if args.status:
            result = [n for n in result if n["status"] == args.status]
    elif args.query == "ready":
        result = ready(nodes)
    elif args.query == "frontier":
        result = bfs_frontier(nodes, args.root)
    elif args.query == "suggestions":
        result = suggestions(nodes, args.root)
    elif args.query == "tree":
        result = bfs_tree(nodes, args.root)
    elif args.query == "proven-lean":
        result = sorted(
            [n for n in nodes.values()
             if n["kind"] == "lean" and n["status"] == "proven"],
            key=lambda node: node["id"]
        )
    elif args.query == "dependents":
        if not args.node:
            parser.error("dependents requires an atom id")
        result = [n for n in nodes.values() if args.node in n["depends_on"]]
    elif args.query == "history":
        if not args.node or args.node not in nodes:
            parser.error("history requires a discovered atom id")
        result = nodes[args.node]["history"]
    elif args.query == "verify":
        if not args.node or args.node not in nodes:
            parser.error("verify requires a discovered atom id")
        node = nodes[args.node]
        if node["kind"] != "lean" or not node["lean_file"]:
            parser.error("verify requires a Lean atom with a lean_file")
        target = node["lean_file"]
        if target.startswith("formalization/"):
            target = target[len("formalization/"):]
        print(f"checking {node['id']}...", flush=True)
        try:
            completed = subprocess.run(
                ["./scripts/check-lean-file.sh", target],
                cwd=ROOT, capture_output=True, text=True, timeout=120
            )
            result = {
                "id": node["id"],
                "status": node["status"],
                "lean_file": node["lean_file"],
                "passed": completed.returncode == 0,
                "exit_code": completed.returncode,
                "output": completed.stdout + completed.stderr,
            }
        except subprocess.TimeoutExpired as error:
            result = {
                "id": node["id"],
                "status": node["status"],
                "lean_file": node["lean_file"],
                "passed": False,
                "exit_code": "timeout",
                "output": (error.stdout or "") + (error.stderr or ""),
            }
    else:
        missing_files = []
        for node in nodes.values():
            if node["kind"] == "lean" and node["status"] == "proven":
                if not node["lean_file"] or not (ROOT / node["lean_file"]).exists():
                    missing_files.append(node["id"])
        root_depths = reachable_depths(nodes, args.root)
        active = [n for n in nodes.values() if n["id"] in root_depths]
        detached = [n for n in nodes.values() if n["id"] not in root_depths]
        result = {
            "root": args.root,
            "root_tree_nodes": len(active),
            "root_tree_open": sum(
                n["status"] not in {"proven", "superseded"} for n in active
            ),
            "root_tree_proven": sum(n["status"] == "proven" for n in active),
            "core_proven": sorted(
                n["id"] for n in detached
                if n["package"] == "core" and n["status"] == "proven"
            ),
            "detached_proven": sorted(
                n["id"] for n in detached
                if n["package"] != "core" and n["status"] == "proven"
            ),
            "missing_front_matter": sorted(n["id"] for n in nodes.values() if n["kind"] == "unclassified"),
            "missing_dependencies": sorted({d for n in nodes.values() for d in n["depends_on"] if d not in nodes}),
            "status_mismatches": sorted(n["id"] for n in nodes.values()
                                         if n["body_status"] is not None and n["status"] != n["body_status"]),
            "missing_graph_links": sorted(n["id"] for n in nodes.values()
                                           if n["depends_on"] and not n["has_graph_links"]),
            "proven_lean_missing_files": sorted(missing_files),
            "source_missing_citations": sorted(n["id"] for n in nodes.values()
                                                 if n["kind"] == "source" and not n["has_source_section"]),
            "cycles": find_cycles(nodes),
        }
        if args.verify_lean:
            failures = []
            checked = []
            candidates = [n for n in nodes.values()
                          if n["kind"] == "lean" and n["status"] == "proven" and n["lean_file"]]
            result["lean_checked"] = checked
            result["lean_failures"] = failures
            for index, node in enumerate(candidates, 1):
                if node["kind"] != "lean" or node["status"] != "proven" or not node["lean_file"]:
                    continue
                target = node["lean_file"]
                if target.startswith("formalization/"):
                    target = target[len("formalization/"):]
                print(f"[{index}/{len(candidates)}] checking {node['id']}...", flush=True,
                      file=sys.stderr if args.json else sys.stdout)
                try:
                    completed = subprocess.run(
                        ["./scripts/check-lean-file.sh", target],
                        cwd=ROOT, capture_output=True, text=True, timeout=120
                    )
                except subprocess.TimeoutExpired as error:
                    failures.append({
                        "id": node["id"],
                        "exit_code": "timeout",
                        "output": (error.stdout or "") + (error.stderr or ""),
                    })
                    checked.append(node["id"])
                    print(f"[{index}/{len(candidates)}] TIMEOUT {node['id']}", flush=True,
                          file=sys.stderr if args.json else sys.stdout)
                    if args.report:
                        Path(args.report).parent.mkdir(parents=True, exist_ok=True)
                        Path(args.report).write_text(json.dumps(result, indent=2, sort_keys=True) + "\n")
                    continue
                checked.append(node["id"])
                if completed.returncode != 0:
                    failures.append({
                        "id": node["id"],
                        "exit_code": completed.returncode,
                        "output": completed.stdout + completed.stderr,
                    })
                    print(f"[{index}/{len(candidates)}] FAIL {node['id']}", flush=True,
                          file=sys.stderr if args.json else sys.stdout)
                else:
                    print(f"[{index}/{len(candidates)}] PASS {node['id']}", flush=True,
                          file=sys.stderr if args.json else sys.stdout)
                if args.report:
                    Path(args.report).parent.mkdir(parents=True, exist_ok=True)
                    Path(args.report).write_text(json.dumps(result, indent=2, sort_keys=True) + "\n")

    if args.report:
        Path(args.report).parent.mkdir(parents=True, exist_ok=True)
        Path(args.report).write_text(json.dumps(result, indent=2, sort_keys=True) + "\n")

    if args.json:
        print(json.dumps(result, indent=2, sort_keys=True))
    elif isinstance(result, dict):
        for key, value in result.items():
            if isinstance(value, list) and all(isinstance(item, str) for item in value):
                rendered = ", ".join(value) if value else "(none)"
            elif value:
                rendered = json.dumps(value, indent=2, sort_keys=True)
            else:
                rendered = "(none)"
            print(f"{key}: {rendered}")
    else:
        for item in result:
            if isinstance(item, dict):
                print(f"{item.get('id', item.get('status'))}: {item.get('status', '')}"
                      f"  {item.get('path', '')}")
            else:
                print(item)


if __name__ == "__main__":
    main()
