---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-architecture-code-performance-20260929"
id: "cl-worker-performance-audit-20260929"
title: "Medir gargalos de workers, filas e banco"
type: "subtask"
status: "in-progress"
priority: "medium"
start: ""
due: ""
progress: 15
assignees: ["[[pedro cezar]]"]
tags: ["arquitetura", "performance", "maintainability", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-current-runtime-baseline-20260929", "cl-refresh-makesure-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-10-02T12:38:00-03:00"
---

# Medir gargalos de workers, filas e banco

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[07-arquitetura-codigo-performance-e-documentacao-tecnica|P2 — Reauditar arquitetura, código morto e gargalos com evidência atual]]

## Resultado esperado

Medir impacto de loops no runtime API (relato atual: até 60 workers de crawl e 4 de knowledge), pools, leases, latências de SQL e backlog; não extrair serviços sem evidência.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Captura real apresenta p50/p95, backlog, espera de lease, erros e CPU/memória por worker/rota.
- [ ] Plano aponta gargalo reproduzido e correção de menor risco antes de nova infraestrutura.
- [ ] Índices/mudanças de query passam benchmark/carga proporcional em banco isolado.
