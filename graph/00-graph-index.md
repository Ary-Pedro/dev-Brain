---
type: moc
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: graphify
status: active
last_verified: 2026-07-30
token_policy: summary-first
tags: [meta, graph, moc]
---

# 00-graph-index — grafos de código

> Visão-texto dos grafos graphify (AST). Um nó-resumo por repo + o grafo global cross-repo.
> Fonte: `graph/<slug>/graph.json` reconstruído por `build-all.sh`. Repos ativos = array `REPOS` deste diretório.

| Repo | Nós | Arestas | Módulos | Nota |
|------|-----|---------|---------|------|
| mailerweb-panel-v2 | 32490 | 53748 | 2031 | [[mailerweb-panel-v2-grafo\|mailerweb-panel-v2]] |
| mailerweb-portal | 831 | 1731 | 95 | [[mailerweb-portal-grafo\|mailerweb-portal]] |
| meudinheiro-v2 | 653 | 1348 | 43 | [[meudinheiro-v2-grafo\|meudinheiro-v2]] |
| megabrain | 1929 | 4353 | 146 | [[megabrain-grafo\|megabrain]] |

Grafo local adicional, fora do `build-all.sh` e do grafo global: [[portfolio-grafo|Portfolio]] — 527 nós, 1.053 arestas e 54 comunidades.

**Grafo global cross-repo:** `graph/devspace-merged.json` — **35903 nós · 61180 arestas** (merge de 4 repos).

> Composição por repo: mailerweb-panel-v2 (32490) + megabrain (1929) + mailerweb-portal (831) + meudinheiro-v2 (653).
> Node-ids namespaced por `repo::` (sem colisão entre repos — ver `build-all.sh`).

## Arquivados (grafos órfãos — não reconstruídos por `build-all.sh`)

> Repos fora do escopo atual. Contagens congeladas na última build; **não confiar como estado atual**.

| Repo | Nota |
|------|------|
| prontuario | [[prontuario-grafo\|prontuario]] |
| faculdade-alessandro | [[faculdade-alessandro-grafo\|faculdade-alessandro]] |

Rebuild grafos: `bash graph/build-all.sh` · resumos: `python graph/summarize.py`.

Camada semântica (embeddings): ver [[hybrid-views]]. Estratégia: [[_strategy]].
