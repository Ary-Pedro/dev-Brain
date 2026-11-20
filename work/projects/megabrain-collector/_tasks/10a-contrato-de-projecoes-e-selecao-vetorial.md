---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[10-projecoes-vetoriais-grafo-cache|P9 — Prototipar projeções opcionais sem tocar a fonte da verdade]]"
id: cl-projection-contract-20260929
title: Definir contrato, ciclo de vida e opções do protótipo
type: subtask
status: done
priority: medium
start: 2026-09-29
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - architecture
  - vector-search
  - prototype
  - backlog-2026-09-29
subtaskIds: []
dependencies: []
createdAt: 2026-09-29T13:47:00-03:00
updatedAt: 2026-09-29T13:47:00-03:00
completed: 2026-09-29
---

# Definir contrato, ciclo de vida e opções do protótipo

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[10-projecoes-vetoriais-grafo-cache|P9 — Prototipar projeções opcionais sem tocar a fonte da verdade]]

## Entrega

Desenho P9 em `makesure/raspagem/06-prototipos/P9-PROJECOES-VETORIAIS-GRAFO-CACHE.md`.

## Critérios concluídos

- [x] Define PostgreSQL como fonte canônica e vetores apenas como IDs candidatos sem verdade/identidade.
- [x] Define campos lógicos para projeção: record/evidence/source/document/revision IDs, locator/chunk, hash, model/version/dimensions, state/epoch/indexed_at.
- [x] Define outbox/worker idempotente, filtros e revalidação canônica, purge, rebuild, watermark, fallback e ausência de dual-write.
- [x] Compara FTS, pgvector, vetor dedicado e Mongo Vector Search sem escolher/adicionar dependência antecipadamente.
- [x] Define métricas/go-no-go e separa decisão de grafo/cache.
- [x] Identifica que `scripts/benchmark_search.py` grava claims fictícios sem cleanup, não mede pgvector e não foi executado.
