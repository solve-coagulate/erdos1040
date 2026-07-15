#!/usr/bin/env python3
"""Generate a searchable HTML view of the atom-query proof graph."""

import argparse
import html
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def query(command, scope=None):
    args = [sys.executable, str(ROOT / "scripts" / "atom-query.py"), command, "--json"]
    if scope:
        args += ["--scope", scope]
    return json.loads(subprocess.check_output(args, cwd=ROOT, text=True))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--scope", help="limit to a package/path such as PT3")
    parser.add_argument("--output", default="dependency-proofs/audit/status.html")
    args = parser.parse_args()

    nodes = query("list", args.scope)
    ready = query("ready", args.scope)
    report_path = ROOT / "dependency-proofs" / "audit" / "latest-audit.json"
    try:
        report = json.loads(report_path.read_text())
    except (FileNotFoundError, json.JSONDecodeError):
        report = {}

    payload = json.dumps({"nodes": nodes, "ready": ready, "report": report})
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
<p><input id=\"filter\" placeholder=\"Filter by atom, package, status, or kind…\"></p>
<table><thead><tr><th>Atom</th><th>Package</th><th>Kind</th><th>Status</th><th>Dependencies</th><th>Lean file</th><th>History</th></tr></thead>
<tbody id=\"atoms\"></tbody></table>
<script>
const data={payload}; const nodes=data.nodes; const counts={{}};
nodes.forEach(n=>counts[n.status]=(counts[n.status]||0)+1);
const cards=document.getElementById('cards');
Object.entries(counts).sort().forEach(([k,v])=>cards.insertAdjacentHTML('beforeend',`<div class=\"card\"><span class=\"num\">${{v}}</span>${{k}}</div>`));
cards.insertAdjacentHTML('beforeend',`<div class=\"card\"><span class=\"num\">${{data.ready.length}}</span>ready candidates</div>`);
cards.insertAdjacentHTML('beforeend',`<div class=\"card\"><span class=\"num failed\">${{(data.report.lean_failures||[]).length}}</span>Lean failures</div>`);
function esc(s){{return String(s??'').replace(/[&<>\"']/g,c=>({{'&':'&amp;','<':'&lt;','>':'&gt;','\"':'&quot;',"'":'&#39;'}}[c]));}}
function render(){{const q=document.getElementById('filter').value.toLowerCase();
document.getElementById('atoms').innerHTML=nodes.filter(n=>JSON.stringify(n).toLowerCase().includes(q)).sort((a,b)=>a.id.localeCompare(b.id)).map(n=>
`<tr><td><code>${{esc(n.id)}}</code><br><small>${{esc(n.path)}}</small></td><td>${{esc(n.package)}}</td><td>${{esc(n.kind)}}</td><td class=\"${{esc(n.status)}}\">${{esc(n.status)}}</td><td>${{n.depends_on.length?'<ul>'+n.depends_on.map(d=>'<li><code>'+esc(d)+'</code></li>').join('')+'</ul>':'—'}}</td><td>${{n.lean_file?'<code>'+esc(n.lean_file)+'</code>':'—'}}</td><td><details><summary>${{n.history.length}} entries</summary><ul>${{n.history.map(h=>'<li>'+esc(h.date||h.observed||'')+': '+esc(h.status)+' '+esc(h.observation||'')+'</li>').join('')}}</ul></details></td></tr>`).join('');}}
document.getElementById('filter').addEventListener('input',render); render();
</script></body></html>"""
    output = ROOT / args.output
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(page)
    print(output)


if __name__ == "__main__":
    main()
