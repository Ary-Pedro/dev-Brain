#!/usr/bin/env bash
# build-all.sh — constrói grafo graphify (AST-only, determinístico, sem LLM) por repo
# e mescla tudo num grafo global do devSpace. Reexecutável (idempotente).
#
# Uso:  bash ~/devSpace/dev-Brain/graph/build-all.sh
# Pré:  graphify instalado em venv (~/.local/share/graphify-venv)
#
# AST-only = só estrutura de código (tree-sitter, 36 langs). Docs/PDF (semântico)
# precisam de LLM via `/graphify <path>` — fora deste script de propósito.

set -uo pipefail
PY="$HOME/.local/share/graphify-venv/bin/python"
OUT="$HOME/devSpace/dev-Brain/graph"
TMP="$OUT/.build-tmp"

# repo|slug|extra_excludes
#   extra_excludes: padrões extra pro detect() (vazio = nenhum), comma-separated
#
# TODOS os repos são construídos numa pasta scratch FORA do repo
# (graph/.build-tmp/<slug>, gitignored), apontando detect() pro path absoluto do
# repo. Nenhum repo de código recebe graphify-out/ — nem os graváveis. Antes só o
# readonly ia pra scratch; universalizado p/ nunca sujar repo de código.
# A scratch é persistente (mantém cache incremental do graphify entre runs).
#
# mailerweb-brain foi REMOVIDO do pipeline: é vault de markdown; build AST-only
# extrai só ruído (5 nós de config do Obsidian, 0 código). O domínio dele é
# mapeado pela via semântica/LLM (`/graphify <path>`) + agent mailerweb-bridge.
# Ver map/mailerweb-brain.md. (Continua read-only — nunca escrever lá.)
REPOS=(
  "$HOME/devSpace/mailerWeb/mailerweb.panel.v2|mailerweb-panel-v2|"
  "$HOME/devSpace/mailerWeb/mailerweb-portal|mailerweb-portal|"
  "$HOME/devSpace/projeto/meuDinheiroNaMaoV2|meudinheiro-v2|"
  "$HOME/devSpace/projeto/megabrain|megabrain|data/"
)

build_one() {
  local repo="$1" slug="$2" excludes="$3"
  [ -d "$repo" ] || { echo "SKIP $slug — dir ausente"; return 1; }
  echo "=== build $slug ($repo) ==="

  # SEMPRE em scratch fora do repo: graphify-out/ nunca nasce no repo de código.
  # detect() aponta pro path absoluto do repo como source.
  local workdir="$TMP/$slug" detect_root="$repo"
  mkdir -p "$workdir"

  ( cd "$workdir" || return 1
    mkdir -p graphify-out
    "$PY" -c "import sys; open('graphify-out/.graphify_python','w').write(sys.executable)"
    echo "$(pwd)" > graphify-out/.graphify_root

    # 1. detect
    "$PY" -c "
import json; from graphify.detect import detect; from pathlib import Path
excludes = [e for e in '$excludes'.split(',') if e]
r = detect(Path('$detect_root'), extra_excludes=excludes or None)
Path('graphify-out/.graphify_detect.json').write_text(json.dumps(r,ensure_ascii=False))
print('  detect:', r.get('total_files'),'files')" || return 1

    # 2. AST extract (código — determinístico)
    "$PY" -c "
import json; from pathlib import Path
from graphify.extract import collect_files, extract
d=json.loads(Path('graphify-out/.graphify_detect.json').read_text())
cf=[]
for f in d.get('files',{}).get('code',[]):
    p=Path(f); cf += (collect_files(p) if p.is_dir() else [p])
if cf:
    r=extract(cf, cache_root=Path('.'))
    print('  AST:', len(r['nodes']),'nodes', len(r['edges']),'edges')
else:
    r={'nodes':[],'edges':[],'input_tokens':0,'output_tokens':0}; print('  AST: sem código')
Path('graphify-out/.graphify_ast.json').write_text(json.dumps(r,ensure_ascii=False))" || return 1

    # 3. semântico vazio (sem LLM) + merge AST→extract
    "$PY" -c "
import json; from pathlib import Path
ast=json.loads(Path('graphify-out/.graphify_ast.json').read_text())
merged={'nodes':ast['nodes'],'edges':ast['edges'],'hyperedges':[],'input_tokens':0,'output_tokens':0}
Path('graphify-out/.graphify_extract.json').write_text(json.dumps(merged,ensure_ascii=False))" || return 1

    # 4. build + cluster + report + graph.json
    "$PY" -c "
import json; from pathlib import Path
from graphify.build import build_from_json
from graphify.cluster import cluster, score_all
from graphify.analyze import god_nodes, surprising_connections, suggest_questions
from graphify.report import generate
from graphify.export import to_json
ex=json.loads(Path('graphify-out/.graphify_extract.json').read_text())
dt=json.loads(Path('graphify-out/.graphify_detect.json').read_text())
G=build_from_json(ex)
if G.number_of_nodes()==0:
    print('  GRAFO VAZIO — pulando'); raise SystemExit(2)
com=cluster(G); coh=score_all(G,com)
labels={cid:'Community '+str(cid) for cid in com}
q=suggest_questions(G,com,labels)
rep=generate(G,com,coh,labels,god_nodes(G),surprising_connections(G,com),dt,{'input':0,'output':0},'.',suggested_questions=q)
Path('graphify-out/GRAPH_REPORT.md').write_text(rep)
to_json(G,com,'graphify-out/graph.json')
print('  grafo:',G.number_of_nodes(),'nós',G.number_of_edges(),'arestas',len(com),'comunidades')"
    local rc=$?
    [ $rc -ne 0 ] && { echo "  FALHOU rc=$rc"; return $rc; }

    # 4b. relativiza source_file: build em scratch usa cache_root=scratch, então
    # o graphify grava source_file ABSOLUTO (/home/.../apps/x.ts). O summarize.py
    # nomeia módulos por top_dir(source_file) — precisa do path relativo ao repo
    # (apps/x.ts). Strip do prefixo abs do repo em nós E arestas. (ids ficam como
    # estão — só chaveiam nós/arestas, não são parseados.)
    REPO_ABS="$repo" "$PY" -c "
import json, os; from pathlib import Path
prefix = os.environ['REPO_ABS'].rstrip('/') + '/'
p = Path('graphify-out/graph.json'); g = json.loads(p.read_text())
def rel(x):
    return x[len(prefix):] if isinstance(x,str) and x.startswith(prefix) else x
for n in g.get('nodes',[]):
    if 'source_file' in n: n['source_file'] = rel(n['source_file'])
for e in (g.get('links') or g.get('edges') or []):
    if 'source_file' in e: e['source_file'] = rel(e['source_file'])
p.write_text(json.dumps(g, ensure_ascii=False))
print('  paths relativizados ao repo')" || return 1

    # 5. copia pro vault COM guarda anti-shrink: nunca sobrescrever um grafo
    # existente (ex: grafo LLM rico) por um AST menor. Replica o refuse-to-shrink
    # do graphify, independente de onde o build rodou.
    mkdir -p "$OUT/$slug"
    NEW_JSON="graphify-out/graph.json" DEST_JSON="$OUT/$slug/graph.json" "$PY" -c "
import json, os, shutil; from pathlib import Path
new=Path(os.environ['NEW_JSON']); dest=Path(os.environ['DEST_JSON'])
n_new=len(json.loads(new.read_text()).get('nodes',[]))
n_old=len(json.loads(dest.read_text()).get('nodes',[])) if dest.exists() else -1
if n_new < n_old:
    print(f'  SKIP copy: novo AST ({n_new} nós) < existente ({n_old} nós) — preserva grafo maior')
else:
    shutil.copyfile(new, dest); print(f'  copiado graph.json ({n_new} nós)')
"
    cp -f graphify-out/GRAPH_REPORT.md "$OUT/$slug/GRAPH_REPORT.md" 2>/dev/null
    echo "  -> $OUT/$slug/"
  )
  local build_rc=$?
  # scratch é PERSISTENTE: mantém o cache incremental do graphify entre runs
  # (reprocessa só arquivo alterado). graph/.build-tmp é gitignored.
  return $build_rc
}

declare -a GRAPHS
declare -a SLUGS
for entry in "${REPOS[@]}"; do
  IFS='|' read -r repo slug excludes <<< "$entry"
  if build_one "$repo" "$slug" "$excludes"; then
    [ -f "$OUT/$slug/graph.json" ] && { GRAPHS+=("$OUT/$slug/graph.json"); SLUGS+=("$slug"); }
  fi
done

# merge cross-repo → grafo global do devSpace
# Nota: NÃO usa `graphify merge-graphs` (CLI) — ele deriva a tag do repo por
# graph.json.parent.parent.name, assumindo estrutura <repo>/graphify-out/graph.json.
# Aqui os grafos vivem em dev-Brain/graph/<slug>/graph.json, então todo
# parent.parent bateria no mesmo dir (dev-Brain/graph) e todo grafo seria
# tagueado igual — colisão de node-id entre repos. Usa prefix_graph_for_global
# direto com o slug real de cada repo.
if [ "${#GRAPHS[@]}" -ge 2 ]; then
  echo "=== merge ${#GRAPHS[@]} grafos -> grafo global ==="
  GRAPHS_PY=$(printf '"%s",' "${GRAPHS[@]}")
  SLUGS_MERGE_PY=$(printf '"%s",' "${SLUGS[@]}")
  "$PY" -c "
import json
import networkx as nx
from networkx.readwrite import json_graph as jg
from graphify.build import prefix_graph_for_global
from pathlib import Path

graph_paths = [$GRAPHS_PY]
slugs = [$SLUGS_MERGE_PY]
merged = nx.Graph()
for gp, slug in zip(graph_paths, slugs):
    data = json.loads(Path(gp).read_text(encoding='utf-8'))
    if 'links' not in data and 'edges' in data:
        data = dict(data, links=data['edges'])
    try:
        G = jg.node_link_graph(data, edges='links')
    except TypeError:
        G = jg.node_link_graph(data)
    prefixed = prefix_graph_for_global(G, slug)
    merged = nx.compose(merged, prefixed)

try:
    out_data = jg.node_link_data(merged, edges='links')
except TypeError:
    out_data = jg.node_link_data(merged)
out_path = Path('$OUT/devspace-merged.json')
out_path.write_text(json.dumps(out_data, indent=2), encoding='utf-8')
print(f'Merged {len(graph_paths)} graphs -> {merged.number_of_nodes()} nodes, {merged.number_of_edges()} edges')
print(f'Written to: {out_path}')
"
fi

# diagramas HTML interativos (tree viewer) por repo + global
echo "=== tree.html (diagrama interativo) ==="
SLUGS_PY=$(printf '"%s",' "${SLUGS[@]}")
"$PY" - <<PYEOF
from pathlib import Path
from graphify.tree_html import write_tree_html
OUT=Path("$OUT")
for s in [$SLUGS_PY]:
    gp=OUT/s/"graph.json"
    if gp.exists():
        try: write_tree_html(gp, OUT/s/f"{s}_tree.html", project_label=s); print("  tree:",s)
        except Exception as e: print("  FALHA",s,repr(e)[:80])
if (OUT/"devspace-merged.json").exists():
    try: write_tree_html(OUT/"devspace-merged.json", OUT/"devspace_tree.html", project_label="devSpace"); print("  tree: devspace (global)")
    except Exception as e: print("  FALHA global",repr(e)[:80])
PYEOF
echo "=== done ==="
