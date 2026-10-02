---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-data-quality-20260929"
id: "cl-quality-dashboard-20260929"
title: "Produzir relatório operacional de qualidade do acervo"
type: "subtask"
status: "in-progress"
priority: "medium"
start: ""
due: ""
progress: 40
assignees: ["[[pedro cezar]]"]
tags: ["quality", "data", "freshness", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-quality-thresholds-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-10-02T00:55:00-03:00"
---

# Produzir relatório operacional de qualidade do acervo

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[04-qualidade-e-medicao-de-dados-reais|P1/P2 — Medir qualidade, frescor e cobertura do conhecimento real]]

## Resultado esperado

Consolidar consultas de diagnóstico não destrutivas: frescor, volume por status, distribuição de fonte, documentos sem extração, rejeições e atraso das filas.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Relatório deriva de banco atual em modo read-only e identifica horário/versão/filtros.
- [ ] Exclui conteúdo sensível/segredos e distingue active, candidate, rejected, stale e unknown.
- [ ] Métrica de operação não confunde material salvo com conhecimento aceito.
