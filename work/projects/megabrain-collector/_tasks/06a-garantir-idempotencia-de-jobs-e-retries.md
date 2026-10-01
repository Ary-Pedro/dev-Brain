---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-idempotency-freshness-20260929"
id: "cl-job-idempotency-20260929"
title: "Garantir idempotência dos dois fluxos de jobs"
type: "subtask"
status: "in-progress"
priority: "high"
start: "2026-09-30T23:45:42-03:00"
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["jobs", "idempotencia", "freshness", "backlog-2026-09-29"]
subtaskIds: []
dependencies: []
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-30T23:45:42-03:00"
---

# Garantir idempotência dos dois fluxos de jobs

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[06-idempotencia-frescor-e-reavaliacao|P1/P2 — Fechar idempotência, retry e política de freshness]]

## Resultado esperado

Validar stable idempotency keys em jobs de sources registradas e crawl queue separadamente, incluindo timeout/restart/lease expirada.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Repetição da mesma solicitação não cria duplicata de documento/revisão/claim.
- [ ] Os fluxos continuam separados; retry de crawl não injeta resource pelo adapter inadequado.
- [ ] Status e erro ficam observáveis e permitam retomar sem executar operações duplicadas.
