---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-api-contract-integration-20260929"
id: "cl-api-contract-runtime-20260929"
title: "Validar endpoints, auth scopes, paginação e erros"
type: "subtask"
status: "in-progress"
priority: "high"
start: "2026-09-30"
due: ""
progress: 10
assignees: ["[[pedro cezar]]"]
tags: ["api", "integracao", "contratos", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-cross-service-readiness-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-30T22:40:00-03:00"
---

# Validar endpoints, auth scopes, paginação e erros

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[02-contrato-api-e-integracao-editorial|P1 — Garantir contrato de API claro e confiável para MegaBrain]]

## Resultado esperado

Percorrer endpoints narrativos e de conhecimento atuais, incluindo categories/catalog/candidates/search/materials resolve e compatibilidade legacy; revisar cursor, limite, 401/403/404/429/5xx.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Cada rota declara read/collect/admin e mutações observáveis; teste real não usa chave admin para operação de leitura.
- [ ] Paginação/cursor e limite têm cobertura de ponta a ponta; nenhum bloco é descartado silenciosamente.
- [ ] Erros são estáveis e explicam retry/falha sem expor credencial ou corpo sensível.
