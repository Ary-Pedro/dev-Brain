---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId:
id: "collector-operational-validation-20260924"
title: "Validar limites operacionais e exportar diagnóstico"
type: "task"
status: "done"
priority: "high"
start: "2026-09-24"
due: ""
progress: 100
assignees: []
tags: ["api", "qa", "operação", "dados"]
subtaskIds: ["collector-inventory-json-20260924", "collector-controlled-crawl-validation-20260924"]
dependencies: []
createdAt: "2026-09-24T00:00:00-03:00"
updatedAt: "2026-09-24T09:15:00-03:00"
completed: "2026-09-24"
---

Objetivo: medir o estado real dos dados já salvos sem reexecutar o inventário inteiro; gerar JSON local consumível pela aplicação; separar limites configurados, falhas esperadas de origem e bugs investigáveis.

Project: [[megabrain-collector|megabrain-collector]]

## Subtasks
- [x] [[mapear-inventario-e-exportar-json|Mapear inventário e exportar JSON]]
- [x] [[validar-crawl-controlado-e-limites|Validar crawl controlado e limites]]