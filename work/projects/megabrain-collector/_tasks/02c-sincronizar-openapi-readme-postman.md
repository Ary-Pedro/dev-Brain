---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-api-contract-integration-20260929"
id: "cl-api-docs-sync-20260929"
title: "Sincronizar contrato, OpenAPI, README e Postman"
type: "subtask"
status: "todo"
priority: "high"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["api", "integracao", "contratos", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-api-contract-runtime-20260929", "cl-research-search-bounds-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Sincronizar contrato, OpenAPI, README e Postman

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[02-contrato-api-e-integracao-editorial|P1 — Garantir contrato de API claro e confiável para MegaBrain]]

## Resultado esperado

Validar documentação contra handlers/schema em execução, incluindo a integração MegaBrain, limites e rotas legadas; não duplicar explicações inconsistentes.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Exemplos executáveis correspondem à API atual e incluem auth scope e erro esperado.
- [ ] Documentação diferencia ler acervo salvo de pesquisar/crawl; fluxo do MegaBrain não usa endpoint de escrita indevido.
- [ ] Compatibilidade e descontinuação têm política/teste e consumidores identificados.
