---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-reconciliation-and-legacy-20260929"
id: "mb-cross-page-discovery-20260929"
title: "Localizar possíveis histórias repetidas entre páginas"
type: "subtask"
status: "backlog"
priority: "medium"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["acervo", "integridade", "legado", "backlog-2026-09-29"]
subtaskIds: []
dependencies: []
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Localizar possíveis histórias repetidas entre páginas

Project: [[MegaBrain|MegaBrain]]
Parent: [[06-reconciliacao-global-e-renders-legados|P2 — Reconciliar histórias paginadas e proteger artefatos legados]]

## Resultado esperado

Desenhar comparação incremental entre páginas/lotes e correspondência candidata, mantendo a regra de não fazer fusão fuzzy automática.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Todos os cursores/lotes relevantes podem ser comparados sem truncar o estado.
- [ ] Candidato mostra razão da correspondência e mantém histórias separadas até decisão humana.
- [ ] Testes com duas histórias parecidas e duas histórias idênticas provam que similaridade não aciona merge.
