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

## Descoberta em lote real — 2026-10-01 17:17 -03:00

- Primeira extração LLM real completada (03b) produziu 8 `entity_resolution_candidate` pendentes por ausência legítima de ID estável; 3 nomes de obra duplicados e 3 sujeitos genéricos. `entity_resolution.confirm/reject` existem como funções, mas não há rota HTTP de listagem/decisão, nem replay seguro do candidato rejeitado para claim após confirmação. Reexecutar LLM sem isso repetiria propostas. Critério de aceite da subtarefa permanece aberto; implementar fluxo revisável antes de promover fatos.
