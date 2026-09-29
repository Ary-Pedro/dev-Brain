---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-knowledge-pipeline-20260929"
id: "cl-relation-semantics-20260929"
title: "Decidir semântica de atualização temporal de claims"
type: "subtask"
status: "backlog"
priority: "medium"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["knowledge", "dados", "extracao", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-real-knowledge-batch-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Decidir semântica de atualização temporal de claims

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[03-materializacao-de-conhecimento-auditavel|P1 — Provar pipeline real de documento para conhecimento auditável]]

## Resultado esperado

Verificar dados/casos de uso reais para confirmar se vocabulário restrito a supports/challenges/corrects é suficiente ou se updates/supersedes são requisitos; não ampliar schema por previsão.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Decisão cita exemplos reais, impacto de consulta/timeline e compatibilidade.
- [ ] Se sem necessidade medida, registrar por que a ausência é intencional; se necessário, desenhar migration aditiva e testes/rollback como tarefa dependente.
