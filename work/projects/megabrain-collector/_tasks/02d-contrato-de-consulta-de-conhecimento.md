---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-api-contract-integration-20260929"
id: "cl-knowledge-query-contract-20260929"
title: "Fechar contrato de consulta com evidências, limites e lacunas"
type: "subtask"
status: "todo"
priority: "high"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["api", "knowledge", "provenance", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-api-contract-runtime-20260929", "cl-real-knowledge-batch-20260929"]
createdAt: "2026-09-29T13:47:00-03:00"
updatedAt: "2026-09-29T13:47:00-03:00"
---

# Fechar contrato de consulta de conhecimento

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[02-contrato-api-e-integracao-editorial|P1 — Garantir contrato de API claro e confiável para MegaBrain]]

## Resultado esperado

Consolidar o contrato estável de `POST /v2/knowledge/query`: plano determinístico, registros/evidências, limites e `as_of`, lacunas, freshness e erros parciais. Pergunta livre é adapter do mesmo contrato, não fonte para inventar conteúdo.

## Critérios de aceite

- [ ] Resposta distingue answer, registros, citações com source/document/revision/locator, limitations, `as_of`, gaps e erros parciais.
- [ ] Cobertura/freshness são explícitas; ausência de evidência resulta em gap/“não sei”, sem conclusão inferida.
- [ ] Consulta conhecida e lacuna são validadas usando material real auditado; fixtures servem apenas para regressão.
- [ ] Cliente MegaBrain consome leitura com scope correto, paginação e contrato documentado/OpenAPI/Postman alinhados.
