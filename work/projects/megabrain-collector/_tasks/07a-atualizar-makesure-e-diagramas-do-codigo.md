---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[07-arquitetura-codigo-performance-e-documentacao-tecnica|P2 — Reauditar arquitetura, código morto e gargalos com evidência atual]]"
id: cl-refresh-makesure-20260929
title: Atualizar Makesure/C4 a partir do código e do runtime atuais
type: subtask
status: in-progress
priority: medium
start: 2026-10-01
due: ""
progress: 80
assignees:
  - "[[pedro cezar]]"
tags:
  - arquitetura
  - performance
  - maintainability
  - backlog-2026-09-29
subtaskIds: []
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T13:34:00-03:00
---

# Atualizar Makesure/C4 a partir do código e do runtime atuais

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[07-arquitetura-codigo-performance-e-documentacao-tecnica|P2 — Reauditar arquitetura, código morto e gargalos com evidência atual]]

## Resultado esperado

Regenerar callgraph, fluxos, import graph e C4 após conferir comandos e árvore real; comparar com desenho ideal e runtime. SVGs existentes não têm freshness provada.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Relatório registra commit/dirty working tree, arquivos de origem, hora de geração e comandos.
- [x] Dois fluxos de entrada e convergência journal/outbox são mostrados corretamente.
- [x] Snapshots antigos são marcados históricos ou substituídos sem perda de evidência.

## Evidência (2026-10-01)

Pasta: `/home/pedroczar/devSpace/projeto/makesure/raspagem` (fora de git).

- Critério 1: `05-comparacao/REGENERACAO-2026-10-01.md` registra commit (`f14ee03246aa235e070d2a2b2736f8795907c3a6`, snapshot via `git archive`; HEAD inicial `5dc88f8`; HEAD final `b6bfe17`), dirty (edições concorrentes de outro agente no worktree, excluídas do snapshot), arquivos de origem, hora (15:49:00-15:49:31 -03:00), comandos e versões (pydeps 3.0.8, structurizr 2026.09.19, PlantUML 1.2026.8, dot 14.1.2). Log em `05-comparacao/evidencias-2026-10-01/gerar-sh.log`. `gerar.sh` agora aceita `COLLECTOR_ROOT`.
- Critério 2: `03-estatico/fluxos/7-convergencia.svg` (curado, `tools/convergencia.dot`) mostra caminho A (`/v2/collections`, `/v2/jobs` -> `queue_loop`) e caminho B (`/v2/admin/crawl-queue` -> `crawl_loop`/`crawl_writer`) convergindo em `journal.publish` -> `knowledge_outbox` -> `knowledge_loop` -> `process_revision` -> `llm_chain`/`llm_providers` -> `RuleExtractor` fallback. `fluxos/5-conhecimento.svg` (gerado) contém `process_revision`, `llm_chain`, `llm_providers`, `resolve_chain`. C4: `02-c4/render/workspace-codigo/structurizr-FluxoSources.svg` e `FluxoCrawl.svg`, componente `llmProviders`. Limite: a aresta publish->outbox é SQL e só aparece no desenho curado/DSL.
- Critério 3: estado de 29/09 copiado integralmente (rsync, 4,4 MB, `diff -rq` limpo) para `_historico/2026-09-29/` ANTES de regenerar; `README.txt` separa HISTÓRICO x ATUAL. `04-runtime/` não regenerado (exigiria subir stack), permanece histórico.
- Pendência: o worktree contém `docs/architecture/generated/` (layout antigo), divergente; ver 07b.

## Review final — 2026-10-01 (orquestrador)
Conferido: `_historico/2026-09-29/` (4,4 MB) preserva o estado anterior; `05-comparacao/REGENERACAO-2026-10-01.md` registra HEAD/dirty/hora/comandos/versões; fluxos 1–7 e C4 regenerados (fluxo 7 = convergência, desenho curado porque o callgraph por AST não enxerga a aresta SQL `journal.publish → knowledge_outbox`). **Ressalva honesta:** os artefatos refletem o snapshot imutável do commit `f14ee03`; o HEAD atual (`b6bfe17`) tem 1 commit a mais (aresta `journal.purge → knowledge_records.redact_document` e a rota de expurgo derivada) que ainda não está nos diagramas — regenerar antes de usar como referência de release. `04-runtime/` (OTel) segue histórico por exigir subir a stack.

## Reaberta após auditoria do estado atual — 2026-10-02

- O relatório documenta corretamente que os diagramas foram gerados do snapshot imutável `f14ee03`, mas já registra que o HEAD era `b6bfe17` e continha ao menos o fluxo `journal.purge → knowledge_records.redact_document` ausente dos desenhos. Portanto, os artefatos não representam nem mesmo o HEAD observado no review.
- Estado atual do worktree do Collector diverge mais: runtime worktree `agent/backlog-loop` em `743a611`; árvore local `513030c` tem alterações não commitadas. Os diagramas não devem ser tratados como arquitetura atual até regeneração a partir de um snapshot explícito do código alvo e nova evidência de runtime.
- Não houve alteração em código/Makesure nesta auditoria. `in-progress`, não `blocked`: faltam atualizar os artefatos e registrar proveniência correta.

