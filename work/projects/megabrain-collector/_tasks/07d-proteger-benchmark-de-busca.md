---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-architecture-code-performance-20260929"
id: "cl-protect-search-benchmark-20260929"
title: "Impedir benchmark sintético de gravar em banco persistente"
type: "subtask"
status: "todo"
priority: "high"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["benchmark", "database", "safety", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-current-runtime-baseline-20260929"]
createdAt: "2026-09-29T13:47:00-03:00"
updatedAt: "2026-09-29T13:47:00-03:00"
---

# Impedir benchmark sintético de gravar em banco persistente

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[07-arquitetura-codigo-performance-e-documentacao-tecnica|P2 — Reauditar arquitetura, código morto e gargalos com evidência atual]]

## Resultado esperado

Auditar e neutralizar `scripts/benchmark_search.py`. Hoje ele gera claims fictícios por `knowledge.save_claim()` usando `COLLECTOR_DATABASE_URL`, não implementa comparação vetorial e não remove os registros. Não executar contra banco persistente.

## Critérios de aceite

- [ ] Execução não consegue inserir fixtures em DB de produto/produção; isolamento de DB descartável é obrigatório e validado antes de qualquer escrita.
- [ ] Fixtures/corpus sintético permanecem rotulados como regressão, nunca como qualidade de acervo ou ganho de recuperação real.
- [ ] Alternativa benchmark real é read-only no canônico, usa conjunto real autorizado/rotulado e escreve apenas projeção em ambiente isolado.
- [ ] Nenhum número de recall/P95 é publicado como comparação vetorial até pgvector/vector estar implementado e comparado no mesmo corpus, filtros e queries.
- [ ] Destruição/cleanup do ambiente descartável e ausência de resíduos são comprovados sem tocar volumes persistentes.
