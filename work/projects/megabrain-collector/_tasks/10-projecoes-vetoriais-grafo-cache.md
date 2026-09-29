---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: ""
id: "cl-optional-projections-p9-20260929"
title: "P9 — Prototipar projeções opcionais sem tocar a fonte da verdade"
type: "task"
status: "backlog"
priority: "medium"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["architecture", "vector-search", "graph", "cache", "backlog-2026-09-29"]
subtaskIds: ["cl-projection-contract-20260929", "cl-vector-real-benchmark-20260929", "cl-graph-cache-measurement-20260929", "cl-projection-go-no-go-20260929"]
dependencies: []
createdAt: "2026-09-29T13:47:00-03:00"
updatedAt: "2026-09-29T13:47:00-03:00"
---

# P9 — Prototipar projeções opcionais sem tocar a fonte da verdade

Project: [[megabrain-collector|megabrain-collector]]

## Resultado esperado

Provar com dados autorizados e uso real se busca vetorial, grafo ou cache melhora o Collector. PostgreSQL continua canônico; toda projeção pode ser desligada, reconstruída e removida sem perda de conhecimento. P9 não é bloqueio de produção se nenhuma necessidade for medida.

## Estado

- [x] Desenho técnico P9 em Makesure: `raspagem/06-prototipos/P9-PROJECOES-VETORIAIS-GRAFO-CACHE.md`.
- [ ] Banco e benchmark: abertos, condicionados ao gate P0–P8 e dados reais rotulados.
- [ ] Provedor vetorial: nenhum selecionado ou instalado.

## Subtasks

- [x] [[10a-contrato-de-projecoes-e-selecao-vetorial|Definir contrato, ciclo de vida e opções do protótipo]]
- [ ] [[10b-benchmark-vetorial-com-conhecimento-real|Benchmark vetorial com conhecimento real autorizado]]
- [ ] [[10c-medicao-grafo-e-cache|Medir necessidade real de grafo e cache]]
- [ ] [[10d-decisao-de-adocao-de-projecoes|Registrar decisão go/no-go, adoção ou adiamento]]
