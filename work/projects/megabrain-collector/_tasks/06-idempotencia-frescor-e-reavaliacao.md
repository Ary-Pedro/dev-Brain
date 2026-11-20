---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: cl-idempotency-freshness-20260929
title: P1/P2 — Fechar idempotência, retry e política de freshness
type: task
status: blocked
priority: high
start: ""
due: ""
progress: 25
assignees:
  - "[[pedro cezar]]"
tags:
  - jobs
  - idempotencia
  - freshness
  - backlog-2026-09-29
subtaskIds:
  - "[[06a-garantir-idempotencia-de-jobs-e-retries|Garantir idempotência dos dois fluxos de jobs]]"
  - "[[06b-politica-de-freshness-e-limites-de-custo|Definir política de freshness antes de agendar revisão]]"
  - "[[06c-fechar-reavaliacao-de-lacuna-apos-extracao|Provar reavaliação de lacuna após materialização]]"
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T12:13:00-03:00
---

# P1/P2 — Fechar idempotência, retry e política de freshness

Project: [[megabrain-collector|megabrain-collector]]

## Resultado esperado

Jobs de fonte e crawl são fluxos independentes, convergem no journal/outbox, e devem resistir a repetições/timeout. Revisão automática de stale claim continua desligada até política de importância/custo ser medida.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Subtasks

- [ ] [[06a-garantir-idempotencia-de-jobs-e-retries|Garantir idempotência dos dois fluxos de jobs]]
- [ ] [[06b-politica-de-freshness-e-limites-de-custo|Definir política de freshness antes de agendar revisão]]
- [ ] [[06c-fechar-reavaliacao-de-lacuna-apos-extracao|Provar reavaliação de lacuna após materialização]]


## Review de grupo — 2026-10-02

06a `done`; 06b `blocked` por ausência de executor, custo medido e produto de controle; 06c `blocked` pela dependência 03b sem materialização aprovada. Parent `blocked`; seguir próximo item independente.
