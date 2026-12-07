from pathlib import Path
import json
from graphify.extract import extract
from graphify.build import build_from_json
from graphify.cluster import cluster
from graphify.export import to_json
source=Path(r'D:\Usuarios\KzAryan\Documents\programar\megabrain-collector-vagas')
out=Path(r'D:\Usuarios\KzAryan\Documents\programar\dev-Brain\graph\megabrain-collector-vagas')
files=sorted(p for d in ['collector','scripts','browser','tests'] for p in (source/d).rglob('*.py'))
r=extract(files,cache_root=out,root=source,parallel=False)
g=build_from_json(r,directed=True)
c=cluster(g)
to_json(g,c,str(out/'graph.json'))
report=f'''# Mapa estrutural — megabrain-collector-vagas

Fonte: {source}
Branch: megabrain-collector-vagas; commit: 513030c5a1056a26dd3d912c76d22178c24e0acf
Extração local Graphify AST em 2026-12-06.
{len(files)} arquivos Python; {g.number_of_nodes()} nós; {g.number_of_edges()} arestas; {len(c)} comunidades.
Somente estrutura do código e relações resolvidas pelo extrator. Não inclui semântica do DOCX/XLSX, execução de serviços, políticas atuais dos sites nem prova de funcionamento. Chamadas dinâmicas podem faltar.
Custo LLM da extração: 0 tokens de entrada/saída (nenhum serviço externo).
'''
(out/'GRAPH_REPORT.md').write_text(report,encoding='utf-8')
print(report)
