---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-knowledge-pipeline-20260929"
id: "cl-human-entity-review-20260929"
title: "Fechar revisão humana de resolução de entidades"
type: "subtask"
status: "todo"
priority: "high"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["knowledge", "dados", "extracao", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-extractor-status-reconcile-20260929", "cl-real-knowledge-batch-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Fechar revisão humana de resolução de entidades

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[03-materializacao-de-conhecimento-auditavel|P1 — Provar pipeline real de documento para conhecimento auditável]]

## Resultado esperado

Implementar/provar rota de revisar, confirmar ou rejeitar candidatos de identidade, preservar justificativa/auditoria e migrar produtores antigos que não usam o identificador estável.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Nome igual não efetua merge silencioso; reviewer pode aceitar/rejeitar e rastrear decisão/alias.
- [ ] IDs estáveis resolvem consultas e relations depois da revisão; produtores antigos migrados ou isolados com compatibilidade explícita.
- [ ] Operação é auditável e reversível segundo política.
