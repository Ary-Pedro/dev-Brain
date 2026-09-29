---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-idempotency-freshness-20260929"
id: "cl-freshness-policy-20260929"
title: "Definir política de freshness antes de agendar revisão"
type: "subtask"
status: "backlog"
priority: "medium"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["jobs", "idempotencia", "freshness", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-job-idempotency-20260929", "cl-quality-thresholds-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Definir política de freshness antes de agendar revisão

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[06-idempotencia-frescor-e-reavaliacao|P1/P2 — Fechar idempotência, retry e política de freshness]]

## Resultado esperado

Medir custo/importância de claim e definir quais records vencem, cadência, quota e limites antes de habilitar schedule automático de P7.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Schedule permanece desligado até política e quotas aprovadas/configuradas.
- [ ] Queries idempotentes/lease impedem duplicação e têm circuit breaker/backoff.
- [ ] Painel mostra custo/volume, próxima execução e opção de pausa.
