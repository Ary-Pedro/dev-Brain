---
token_policy: summary-first
kanban-plugin: basic
type: moc
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: human
source: human
status: active
tags: [meta, kanban, board]
---
## Backlog

- [ ] Notas de stack desatualizadas: `typescript-next` (Next 15/16 caching/Turbopack) · `java-spring` (3.3 EOL → 3.5/4.x) · `python-django` (async + 5.2 LTS) · exemplo Celery `select_for_update` fora de atomic #know
- [ ] `context-packet.py`: filtrar lessons cross-repo por stack — hoje puxa Django em projeto Next #automation
- [ ] Rotina Graphify: `graph/repos.json` + `update-graphs.py` + `prune-stale.py` (cadência por peso do repo) #graph
- [ ] `generated_at` + `source_commit` nos digests do graphify #graph
- [ ] PostCommit hook `graphify --update` nos repos de código #automation
- [ ] graphify semântico em `prontuario` + `mailerweb-portal` #graph
- [ ] Re-triar `dev-brain_missing-links.md` (73 pares) via [[brain-architect]] #brain
- [ ] WABA trio: links recíprocos + reavaliar `scope` (genérico Meta = cross-repo?) #brain
- [ ] Local REST API + bloco MCP (porta 27124 no docker) — só se filesystem não bastar #dev-brain @P2
- [ ] P2 Obsidian browser (stream Selkies) — cosmético #infra


## Doing


## Revisão


## Bloqueado

- [ ] Fatiar mailerweb por domínios — `mailerweb-brain` é **read-only**. Só dá p/ instruir [[mailerweb-bridge]] a retornar escopo-domínio, não criar `domains/` lá #mailerweb
- [ ] `obsidian-advanced-uri` + `excalibrain` — segurar até o `doctor.py` zerar; hoje ainda há wikilink quebrado e o excalibrain desenharia o defeito #plugins


## Done

**Complete**
- [x] Config de destino: `Ctrl+N` → `NOTAS/`, daily → `daily/`, Templater por pasta (2026-08-13)
- [x] `Home.md` como esteira de decisão + plugin `homepage` (2026-08-13)
- [x] Plugins quebrados: Style Settings (main.js era um 404) e Commander (pasta ≠ manifest.id) (2026-08-13)
- [x] `scripts/add-plugin.sh` + `scripts/plugins.tsv` — instalar plugin em 1 comando (2026-08-13)
- [x] Geradores emitem frontmatter canônico — `summarize.py`/`vector-map.py`/hooks patchados
- [x] Grafo semântico propagado — meudinheiro + prontuario + portal (3/5)
- [x] Papéis de agent cobertos: dba/uiux/devops/project-watcher/qa/architect/data/process
- [x] 3 proj cards faltantes + `token_weight`
- [x] frontmatter normalizado (69 notas, schema [[_frontmatter]])
- [x] `decisions/` (ADR) + ADR-0001/0002/0003
- [x] dashboard plugin-free + coluna de custo


%% kanban:settings
```
{"kanban-plugin":"basic","show-checkboxes":true}
```
%%
