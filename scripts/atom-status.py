#!/usr/bin/env python3
"""Generate a searchable HTML view of the atom-query proof graph."""

import argparse
import html
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def static_row(node):
    dependencies = (
        "<ul>" + "".join(
            f"<li><code>{html.escape(str(dep))}</code></li>"
            for dep in node["depends_on"]
        ) + "</ul>"
        if node["depends_on"] else "—"
    )
    history_items = []
    for item in node["history"]:
        if isinstance(item, dict):
            date = item.get("date", item.get("observed", ""))
            status = item.get("status", "")
            observation = item.get("observation", "")
        else:
            date, status, observation = "", "", item
        history_items.append(
            f"<li>{html.escape(str(date))}: {html.escape(str(status))} "
            f"{html.escape(str(observation))}</li>"
        )
    history = "<ul>" + "".join(history_items) + "</ul>"
    return (
        f"<tr><td>{html.escape(node['graph_group'])}</td>"
        f"<td>{html.escape(str(node['tree_order'] or '—'))}</td>"
        f"<td>{html.escape(str(node['depth'] if node['depth'] is not None else '—'))}</td>"
        f"<td><code>{html.escape(node['id'])}</code><br>"
        f"<small>{html.escape(node['path'])}</small></td>"
        f"<td>{html.escape(node['package'])}</td>"
        f"<td>{html.escape(node['kind'])}</td>"
        f"<td class=\"{html.escape(str(node['status']))}\">"
        f"{html.escape(str(node['status']))}</td>"
        f"<td>{dependencies}</td>"
        f"<td>{('<code>' + html.escape(node['lean_file']) + '</code>') if node['lean_file'] else '—'}</td>"
        f"<td><details><summary>{len(node['history'])} entries</summary>"
        f"{history}</details></td></tr>"
    )


def query(command, scope=None, root=None):
    args = [sys.executable, str(ROOT / "scripts" / "atom-query.py"), command, "--json"]
    if scope:
        args += ["--scope", scope]
    if root:
        args += ["--root", root]
    return json.loads(subprocess.check_output(args, cwd=ROOT, text=True))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--scope", help="limit to a package/path such as PT3")
    parser.add_argument("--root", default="EHP-capacity-one",
                        help="root atom used for depth and BFS ordering")
    parser.add_argument("--output", default="dependency-proofs/audit/status.html")
    args = parser.parse_args()

    nodes = query("list", args.scope, args.root)
    ready = query("ready", args.scope)
    frontier = query("frontier", args.scope, args.root)
    suggestions = query("suggestions", args.scope, args.root)
    tree = query("tree", args.scope, args.root)
    report_path = ROOT / "dependency-proofs" / "audit" / "latest-audit.json"
    try:
        report = json.loads(report_path.read_text())
    except (FileNotFoundError, json.JSONDecodeError):
        report = {}

    order = {node["id"]: index + 1 for index, node in enumerate(tree)}
    for node in nodes:
        node["tree_order"] = order.get(node["id"])
        node["graph_group"] = (
            "active-root-tree" if node["depth"] is not None
            else "detached-core" if node["package"] == "core"
            else "detached-dependency"
        )
    nodes.sort(key=lambda node: (
        node["tree_order"] is None,
        node["tree_order"] if node["tree_order"] is not None else 10**9,
        node["id"],
    ))
    static_rows = "\n".join(static_row(node) for node in nodes)
    payload = json.dumps({"nodes": nodes, "ready": ready, "frontier": frontier,
                          "suggestions": suggestions, "tree": tree,
                          "report": report, "root": args.root})
    payload = payload.replace("</", "<\\/")
    title = html.escape("Erdos 1040 atom status")
    page = f"""<!doctype html>
<html lang=\"en\"><head><meta charset=\"utf-8\">
<meta name=\"viewport\" content=\"width=device-width,initial-scale=1\">
<title>{title}</title>
<style>
body{{font:15px system-ui,sans-serif;line-height:1.4;margin:2rem;color:#202124;background:#fafafa}}
h1{{margin-bottom:.2rem}} .muted{{color:#666}} .cards{{display:flex;flex-wrap:wrap;gap:.7rem;margin:1rem 0}}
.card{{background:white;border:1px solid #ddd;border-radius:8px;padding:.7rem 1rem;min-width:8rem}}
.num{{display:block;font-size:1.7rem;font-weight:700}} table{{border-collapse:collapse;width:100%;background:white}}
th,td{{border:1px solid #ddd;padding:.45rem;text-align:left;vertical-align:top}} th{{background:#eee;position:sticky;top:0}}
code{{font-size:.9em}} .proven{{color:#176b32}} .needs-check{{color:#9b4d00}} .source-needed-for-decomposition{{color:#7a3e9d}}
.assembly{{color:#885500}} .failed{{color:#b00020}} input{{padding:.5rem;width:min(34rem,90%)}}
details{{margin:.5rem 0}} ul{{margin-top:.25rem}}
</style></head><body>
<h1>{title}</h1><div class=\"muted\">Generated from atom front matter and the latest audit report.</div>
<div id=\"cards\" class=\"cards\"></div>
<p class=\"muted\">Root: <code>{html.escape(args.root)}</code>. Depth 0 is the root; each dependency is one level deeper. The frontier is the lowest-depth unresolved, undecomposed layer.</p>
<details open><summary>Suggested next atoms</summary><ul id=\"suggestions\"></ul></details>
<p><input id=\"filter\" placeholder=\"Filter by atom, package, status, or kind…\"></p>
<table><thead><tr><th>Group</th><th>Order</th><th>Depth</th><th>Atom</th><th>Package</th><th>Kind</th><th>Status</th><th>Dependencies</th><th>Lean file</th><th>History</th></tr></thead>
<tbody id=\"atoms\">{static_rows}</tbody></table>
<noscript><p>JavaScript is disabled; the complete atom table is shown above, but filtering is unavailable.</p></noscript>
<script>
const data={payload}; const nodes=data.nodes; const counts={{}};
nodes.forEach(n=>counts[n.status]=(counts[n.status]||0)+1);
const cards=document.getElementById('cards');
Object.entries(counts).sort().forEach(([k,v])=>cards.insertAdjacentHTML('beforeend',`<div class=\"card\"><span class=\"num\">${{v}}</span>${{k}}</div>`));
cards.insertAdjacentHTML('beforeend',`<div class=\"card\"><span class=\"num\">${{data.ready.length}}</span>ready candidates</div>`);
const frontierDepth=data.frontier.length?data.frontier[0].depth:'—';
cards.insertAdjacentHTML('beforeend',`<div class=\"card\"><span class=\"num\">${{frontierDepth}}</span>frontier depth</div>`);
cards.insertAdjacentHTML('beforeend',`<div class=\"card\"><span class=\"num\">${{data.frontier.length}}</span>frontier atoms</div>`);
cards.insertAdjacentHTML('beforeend',`<div class=\"card\"><span class=\"num\">${{data.report.root_tree_open??0}}</span>root-tree open</div>`);
cards.insertAdjacentHTML('beforeend',`<div class=\"card\"><span class=\"num\">${{data.report.root_tree_proven??0}}</span>root-tree proven</div>`);
cards.insertAdjacentHTML('beforeend',`<div class=\"card\"><span class=\"num\">${{(data.report.core_proven||[]).length}}</span>core proven</div>`);
cards.insertAdjacentHTML('beforeend',`<div class=\"card\"><span class=\"num\">${{(data.report.detached_proven||[]).length}}</span>detached proven</div>`);
cards.insertAdjacentHTML('beforeend',`<div class=\"card\"><span class=\"num failed\">${{(data.report.lean_failures||[]).length}}</span>Lean failures</div>`);
function esc(s){{return String(s??'').replace(/[&<>\"']/g,c=>({{'&':'&amp;','<':'&lt;','>':'&gt;','\"':'&quot;',"'":'&#39;'}}[c]));}}
document.getElementById('suggestions').innerHTML=data.suggestions.map(n=>
`<li><code>${{esc(n.id)}}</code> — ${{esc(n.suggestion)}}; depth ${{n.depth??'—'}} — ${{esc(n.reason)}}</li>`).join('');
function render(){{const q=document.getElementById('filter').value.toLowerCase();
document.getElementById('atoms').innerHTML=nodes.filter(n=>JSON.stringify(n).toLowerCase().includes(q)).sort((a,b)=>(a.tree_order??Infinity)-(b.tree_order??Infinity)||a.id.localeCompare(b.id)).map(n=>
`<tr><td>${{esc(n.graph_group)}}</td><td>${{n.tree_order??'—'}}</td><td>${{n.depth??'—'}}</td><td><code>${{esc(n.id)}}</code><br><small>${{esc(n.path)}}</small></td><td>${{esc(n.package)}}</td><td>${{esc(n.kind)}}</td><td class=\"${{esc(n.status)}}\">${{esc(n.status)}}</td><td>${{n.depends_on.length?'<ul>'+n.depends_on.map(d=>'<li><code>'+esc(d)+'</code></li>').join('')+'</ul>':'—'}}</td><td>${{n.lean_file?'<code>'+esc(n.lean_file)+'</code>':'—'}}</td><td><details><summary>${{n.history.length}} entries</summary><ul>${{n.history.map(h=>'<li>'+esc(h.date||h.observed||'')+': '+esc(h.status)+' '+esc(h.observation||'')+'</li>').join('')}}</ul></details></td></tr>`).join('');}}
document.getElementById('filter').addEventListener('input',render); render();
</script></body></html>"""
    output = ROOT / args.output
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(page)
    print(output)


if __name__ == "__main__":
    main()
