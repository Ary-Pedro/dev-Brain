---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-optional-projections-p9-20260929"
id: "cl-vector-real-benchmark-20260929"
title: "Benchmark vetorial com conhecimento real autorizado"
type: "subtask"
status: "backlog"
priority: "medium"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["vector-search", "data-quality", "benchmark", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-real-knowledge-batch-20260929", "cl-human-quality-sample-20260929", "cl-protect-search-benchmark-20260929", "cl-projection-contract-20260929", "cl-migration-backup-rollback-20260929"]
createdAt: "2026-09-29T13:47:00-03:00"
updatedAt: "2026-09-29T13:47:00-03:00"
---

# Benchmark vetorial com conhecimento real autorizado

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[10-projecoes-vetoriais-grafo-cache|P9 — Prototipar projeções opcionais sem tocar a fonte da verdade]]

## Resultado esperado

Comparar baseline real atual (FTS/query canônica) com FTS + pgvector, em clone isolado e read-only no canônico. Se pgvector não servir, registrar motivo antes de qualquer backend externo. Não enviar texto a serviço de embedding externo sem autorização específica.

## Critérios de aceite

- [ ] P1–P8 e segurança/retention do corpus autorizam o experimento; corpus e consultas reais rotulados por humano, com denominadores e split documentados.
- [ ] Não usa seed, mock, fixture fictícia ou corpus sintético como prova de relevância/qualidade; não escreve no banco canônico.
- [ ] Limiares de recall/precision@k ou nDCG, filtros, p50/p95, RAM/CPU/disk, lag, custo, rebuild e purge são definidos antes da execução.
- [ ] Recupera IDs de evidência e carrega texto/proveniência do PostgreSQL; confirma autorização no canônico antes de exibir.
- [ ] Vetor indisponível degrada para busca canônica; apagar projeção não altera resposta fundamentada.
