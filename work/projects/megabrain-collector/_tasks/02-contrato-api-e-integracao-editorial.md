---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: cl-api-contract-integration-20260929
title: P1 — Garantir contrato de API claro e confiável para MegaBrain
type: task
status: blocked
priority: high
start: 2026-09-30
due: ""
progress: 10
assignees:
  - "[[pedro cezar]]"
tags:
  - api
  - integracao
  - contratos
  - backlog-2026-09-29
subtaskIds:
  - "[[02a-validar-endpoints-escopos-e-paginacao|Validar endpoints, auth scopes, paginação e erros]]"
  - "[[02b-busca-combinada-e-limites-de-descoberta|Validar busca combinada local + exploratória e limites]]"
  - "[[02c-sincronizar-openapi-readme-postman|Sincronizar contrato, OpenAPI, README e Postman]]"
  - "[[02d-contrato-de-consulta-de-conhecimento|Fechar contrato de consulta com evidências, limites e lacunas]]"
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T04:03:00-03:00
---

# P1 — Garantir contrato de API claro e confiável para MegaBrain

Project: [[megabrain-collector|megabrain-collector]]

## Resultado esperado

Source Collector expõe pesquisa/catálogo/candidatos/materiais; MegaBrain apenas consome pela API. Tornar limites, escopos, estados, paginação, truncamento, custo e erros consistentes sem quebrar os fluxos genéricos de coleta.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Subtasks

- [ ] [[02a-validar-endpoints-escopos-e-paginacao|Validar endpoints, auth scopes, paginação e erros]]
- [ ] [[02b-busca-combinada-e-limites-de-descoberta|Validar busca combinada local + exploratória e limites]]
- [ ] [[02c-sincronizar-openapi-readme-postman|Sincronizar contrato, OpenAPI, README e Postman]]
- [ ] [[02d-contrato-de-consulta-de-conhecimento|Fechar contrato de consulta com evidências, limites e lacunas]]


## Gate do grupo — 2026-10-02 04:03 -03:00

- 02a/02b/02c `done`; 02d está `blocked` pelo fato de nenhum cliente MegaBrain consumir knowledge query no fluxo factual ainda inexistente. Contrato Collector está validado; parent permanece bloqueado até modo factual/cliente, sem adaptar ficção.
