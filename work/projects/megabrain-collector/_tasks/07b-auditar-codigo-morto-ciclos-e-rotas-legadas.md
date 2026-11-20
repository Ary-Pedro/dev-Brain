---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[07-arquitetura-codigo-performance-e-documentacao-tecnica|P2 — Reauditar arquitetura, código morto e gargalos com evidência atual]]"
id: cl-dead-code-cycle-audit-20260929
title: Auditar ciclos, código morto e rotas legadas atuais
type: subtask
status: done
priority: medium
start: 2026-10-01
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - arquitetura
  - performance
  - maintainability
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[07a-atualizar-makesure-e-diagramas-do-codigo|Atualizar Makesure/C4 a partir do código e do runtime atuais]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T18:10:00-03:00
---

# Auditar ciclos, código morto e rotas legadas atuais

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[07-arquitetura-codigo-performance-e-documentacao-tecnica|P2 — Reauditar arquitetura, código morto e gargalos com evidência atual]]

## Resultado esperado

Revalidar ciclo adapters/web/extractor/gateway, endpoints, módulos e componentes citados pelos relatórios antigos. Não assumir que localização de classe ou arquivo prova execução/uso.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Achados apontam import/call sites, rota acessível, consumo e risco.
- [x] Remoção só é proposta após teste de consumidor e inventário de uso; endpoints compatíveis não são removidos sem plano.
- [x] Working tree não é limpa/resetada nem arquivos pré-alterados sobrescritos.

## Evidência (2026-10-01)

Relatório: `/home/pedroczar/devSpace/projeto/makesure/raspagem/05-comparacao/AUDITORIA-CODIGO-MORTO-CICLOS-ROTAS-2026-10-01.md`; brutos em `.../05-comparacao/evidencias-2026-10-01/` (vulture 2.16, pydeps, OpenAPI de 48 operações, ciclos por AST).

- Critério 1: achados com arquivo:linha e classe remover/manter/decidir. Ciclos: um SCC de 13 módulos, 23 ciclos, TODOS fechados por imports adiados em função (zero ciclos de topo); hub = `storage.py:118,121`. O ciclo adapters/gateway antigo não existe mais; web<->extractor persiste (`extractor.py:54-126`, `web.py:299`). Rotas: 7 operações consumidas pelo MegaBrain (`radar/collector.py`, `operations.py:60`); `/v2/changes` e `/v2/jobs` configurados no MegaBrain (`CHANGES_ENABLED=1`) mas sem consumidor em código.
- Critério 2: nada foi proposto para remoção imediata; candidatos mortos (`backfill_from_journal`, `schedule_stale`/`knowledge_quality`, `entity_resolution.confirm/reject`, etc.) estão "decidir" e só testes os chamam; `/v1/*` classificado "manter".
- Critério 3: nenhum arquivo do worktree/megabrain-collector foi editado ou limpo (`git status --porcelain` do worktree vazio no fim; as edições vistas no meio foram de outro agente). Análise sobre snapshot em `/tmp`. Vulture rodou via `uvx` temporário.

## Review final — 2026-10-01 (orquestrador)
Reconferido por busca própria: `backfill_from_journal`, `schedule_stale`, `pending_gap_queries`, `archive_unapproved_failures` e `entity_ids_for_name` têm 0 chamadores em `collector/` e `scripts/` (só testes); `/v2/changes` e `/v2/jobs*` não têm consumidor no código do MegaBrain e `RADAR_COLLECTOR_CHANGES_ENABLED` não é lida por nenhum `.py/.ts/.tsx`. Auditoria é somente relatório: nada removido; todos os itens “decidir” são decisão do proprietário (ex.: ciclo `storage ↔ domínio` fechado por imports adiados, severidade média). Relatório em `makesure/raspagem/05-comparacao/AUDITORIA-CODIGO-MORTO-CICLOS-ROTAS-2026-10-01.md`.
