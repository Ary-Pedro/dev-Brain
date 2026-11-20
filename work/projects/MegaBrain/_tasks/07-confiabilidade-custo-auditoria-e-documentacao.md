---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId:
id: mb-reliability-quality-audit-20260929
title: P1/P2 — Controlar custo, velocidade, código morto e documentação
type: task
status: done
priority: high
start: ""
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - arquitetura
  - performance
  - confiabilidade
  - backlog-2026-09-29
subtaskIds:
  - "[[07a-limites-custo-idempotencia-e-anti-fanout|Limitar custo, duplicação e fan-out de geração]]"
  - "[[07b-tratar-429-sem-fallback-ou-retry-silencioso|Tratar 429 e recovery sem fallback silencioso]]"
  - "[[07c-auditar-codigo-morto-e-gargalos-reais|Auditar código morto, redundâncias e gargalos com evidência]]"
  - "[[07d-alinhar-deploy-documentacao-e-gates|Alinhar deploy, documentação e gates de release]]"
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T11:46:00-03:00
---

# P1/P2 — Controlar custo, velocidade, código morto e documentação

Project: [[MegaBrain|MegaBrain]]

## Resultado esperado

Realizar auditoria atual no código alterado e runtime, sem limpar/resetar a working tree. Priorizar bloqueios de funcionamento, solicitações redundantes, código comprovadamente morto, gargalos medidos, limites de execução/custo e documentação que confunde provider/catalog/composer.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Subtasks

- [x] [[07a-limites-custo-idempotencia-e-anti-fanout|Limitar custo, duplicação e fan-out de geração]]
- [x] [[07b-tratar-429-sem-fallback-ou-retry-silencioso|Tratar 429 e recovery sem fallback silencioso]]
- [x] [[07c-auditar-codigo-morto-e-gargalos-reais|Auditar código morto, redundâncias e gargalos com evidência]]
- [x] [[07d-alinhar-deploy-documentacao-e-gates|Alinhar deploy, documentação e gates de release]]


## Review do grupo — 2026-10-02

07a, 07b, 07c e 07d revisadas e `done`. Evidência: correções em commits locais `0c4a85f`, `d752755`; 19 testes focados passaram; health, fila e API cruzada responderam 200; `make smoke-integration`, `make docs-check`, Studio typecheck e npm audit passaram. Endpoints de compatibilidade não usados no fluxo foram mantidos quando testes/redirects comprovam contrato; modos narrativos futuros seguem documentados como não implementados. Working trees MegaBrain/Collector sem alteração pendente nesta auditoria; nenhum push executado.
