---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-data-quality-20260929"
id: "cl-human-quality-sample-20260929"
title: "Amostrar e rotular conhecimento real"
type: "subtask"
status: "todo"
priority: "high"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["quality", "data", "freshness", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-real-knowledge-batch-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Amostrar e rotular conhecimento real

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[04-qualidade-e-medicao-de-dados-reais|P1/P2 — Medir qualidade, frescor e cobertura do conhecimento real]]

## Resultado esperado

Criar lote amostral autorizado, diverso e revisado por humano; avaliar evidência, atribuição, extração/rejeição, truncamento e identidade.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Amostra registra critério de seleção, quantidade/grão, avaliadores e divergências.
- [ ] Métricas separam precisão de claim, validade de evidência, duplicata, truncamento e cobertura.
- [ ] Não se usa fixture ou número de candidatos como proxy de acurácia.
