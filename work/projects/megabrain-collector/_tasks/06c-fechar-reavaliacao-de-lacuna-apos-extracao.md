---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-idempotency-freshness-20260929"
id: "cl-research-reevaluation-20260929"
title: "Provar reavaliação de lacuna após materialização"
type: "subtask"
status: "todo"
priority: "high"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["jobs", "idempotencia", "freshness", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-real-knowledge-batch-20260929", "cl-research-search-bounds-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T13:47:00-03:00"
---

# Provar reavaliação de lacuna após materialização

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[06-idempotencia-frescor-e-reavaliacao|P1/P2 — Fechar idempotência, retry e política de freshness]]

## Resultado esperado

Percorrer research run real que recebe needs_discovery, volta após coleta autorizada e extração e recalcula status com novo conhecimento/evidência.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Query reavaliada aponta novos IDs/evidências e `as_of`; sem resultado permanece gap.
- [ ] Novo material não sobrescreve histórico ou simula fechamento.
- [ ] A API não pula aprovação de discovery/crawl.
- [ ] Alteração/retração invalida somente projeções do registro/revisão afetados; falha deixa watermark/lag observável, sem servir resultado obsoleto como atual.
