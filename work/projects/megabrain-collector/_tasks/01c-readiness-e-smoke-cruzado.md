---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-runtime-data-release-20260929"
id: "cl-cross-service-readiness-20260929"
title: "Validar readiness cruzada Collector ↔ MegaBrain"
type: "subtask"
status: "in-progress"
priority: "high"
start: "2026-09-30"
due: ""
progress: 10
assignees: ["[[pedro cezar]]"]
tags: ["runtime", "dba", "release", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-current-runtime-baseline-20260929", "cl-migration-backup-rollback-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-30T16:29:15-03:00"
---

# Validar readiness cruzada Collector ↔ MegaBrain

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[01-estado-runtime-dados-e-release|P1 — Restabelecer evidência de runtime, dados e release]]

## Resultado esperado

Depois de levantar as duas aplicações, verificar escopos da chave, DNS/rede externa do Compose, `/health/ready` e endpoints reais que o MegaBrain consome.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Chamada a categorias/catalog/candidates/resolve passa pelo endereço/API e scope correto.
- [ ] Recriar qualquer serviço conserva a rede externa necessária; readiness interna não mascara quebra de integração.
- [ ] Evidência inclui status/resposta com texto redigido e evita mock/seed.


## Execução — 2026-09-30

- Em andamento. Próximo passo: validar API e configuração de rede real entre Collector e MegaBrain, sem mock/seed.
