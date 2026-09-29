---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-data-quality-20260929"
id: "cl-quality-thresholds-20260929"
title: "Definir limiares de qualidade e cobertura"
type: "subtask"
status: "backlog"
priority: "medium"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["quality", "data", "freshness", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-human-quality-sample-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Definir limiares de qualidade e cobertura

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[04-qualidade-e-medicao-de-dados-reais|P1/P2 — Medir qualidade, frescor e cobertura do conhecimento real]]

## Resultado esperado

A partir da amostra, definir critérios de aceitação para dados e query por rota/categoria/origem; estabelecer retorno “não sei” quando faltam evidências.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Cada limiar tem unidade/grão, fonte de dado, janela e responsável.
- [ ] Query mostra lacuna e `as_of`; freshness não significa verdade.
- [ ] Limiar ruim bloqueia expansão de coleta/extractor em vez de ser ocultado por média.
