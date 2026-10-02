---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-discovery-coverage-20260929"
id: "cl-search-diversity-20260929"
title: "Avaliar diversidade e eficácia das pesquisas exploratórias"
type: "subtask"
status: "in-progress"
priority: "medium"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["discovery", "sources", "governance", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-research-search-bounds-20260929", "cl-source-coverage-map-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-10-02T04:05:01-03:00"
---

# Avaliar diversidade e eficácia das pesquisas exploratórias

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[05-discovery-cobertura-e-politica-de-origens|P2 — Ampliar cobertura com descoberta genérica e governada]]

## Resultado esperado

Revisar queries múltiplas, variação de domínios, duplicação e relevância nas chamadas de research; evitar que a fonte dominante ou um buscador determine todas as respostas.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Relatório mostra domínio/adapter/query e material realmente salvo, não só URL candidata.
- [ ] Repetições e fontes sobrepostas são detectáveis; usuário pode alterar consulta/categorias.
- [ ] A API informa cobertura limitada sem fingir resultados para preencher quota.
