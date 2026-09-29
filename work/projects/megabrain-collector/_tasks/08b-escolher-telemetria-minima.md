---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-observability-slo-20260929"
id: "cl-minimal-telemetry-20260929"
title: "Escolher telemetria mínima e decidir OTel/SigNoz"
type: "subtask"
status: "backlog"
priority: "medium"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["observability", "slo", "operations", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-slo-definition-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Escolher telemetria mínima e decidir OTel/SigNoz

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[08-observabilidade-slo-e-diagnostico-operacional|P2 — Definir SLOs e observabilidade mínima útil]]

## Resultado esperado

Avaliar traces e outputs existentes em `makesure/raspagem/04-runtime/otel` e necessidades atuais; comparar logs/métricas estruturados com serviço dedicado antes de adicionar dependência.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Decisão inclui custo, retenção, segredo, manutenção e perguntas operacionais que serão respondidas.
- [ ] Se OTel/SigNoz não tiver valor proporcional, documentar adiamento sem bloquear API.
- [ ] Se aprovado, instalar incrementalmente e provar trace de request→worker→outbox sem payload sensível.
