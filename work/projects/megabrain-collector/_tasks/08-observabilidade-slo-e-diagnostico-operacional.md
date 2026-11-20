---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: cl-observability-slo-20260929
title: P2 — Definir SLOs e observabilidade mínima útil
type: task
status: done
priority: medium
start: ""
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - observability
  - slo
  - operations
  - backlog-2026-09-29
subtaskIds:
  - "[[08a-definir-slo-por-rota-e-fila|Definir SLO por API, worker e fila]]"
  - "[[08b-escolher-telemetria-minima|Escolher telemetria mínima e decidir OTel/SigNoz]]"
  - "[[08c-alertas-e-diagnostico-de-falhas|Fechar alertas e diagnóstico operacional acionável]]"
  - "[[08d-dashboard-local-seguro-e-responsivo|Endurecer UX e segurança do dashboard local]]"
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T15:20:00-03:00
---

# P2 — Definir SLOs e observabilidade mínima útil

Project: [[megabrain-collector|megabrain-collector]]

## Resultado esperado

O release exige SLO por rota; Makesure registra OTel/SigNoz como pendente. Decidir menor solução que ajude operação em vez de instalar stack/custo por inércia. Medir APIs, jobs, extraction, discovery e integração consumidor.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Subtasks

- [x] [[08a-definir-slo-por-rota-e-fila|Definir SLO por API, worker e fila]]
- [x] [[08b-escolher-telemetria-minima|Escolher telemetria mínima e decidir OTel/SigNoz]]
- [x] [[08c-alertas-e-diagnostico-de-falhas|Fechar alertas e diagnóstico operacional acionável]]
- [x] [[08d-dashboard-local-seguro-e-responsivo|Endurecer UX e segurança do dashboard local]]
