---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[07-arquitetura-codigo-performance-e-documentacao-tecnica|P2 — Reauditar arquitetura, código morto e gargalos com evidência atual]]"
id: cl-protect-search-benchmark-20260929
title: Remover benchmark sintético que gravava no banco
type: subtask
status: done
priority: high
start: ""
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - benchmark
  - database
  - safety
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[01a-levantar-runtime-e-banco-atuais|Levantar runtime e banco reais em modo seguro]]"
createdAt: 2026-09-29T13:47:00-03:00
updatedAt: 2026-09-29T14:05:00-03:00
completed: 2026-09-29
---

# Remover benchmark sintético que gravava no banco

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[07-arquitetura-codigo-performance-e-documentacao-tecnica|P2 — Reauditar arquitetura, código morto e gargalos com evidência atual]]

## Resultado entregue — 2026-09-29

Removido `scripts/benchmark_search.py`: era um gerador de 200 claims fictícios, com commits no banco configurado e sem limpeza. Além de risco de contaminação, só verificava se a extensão `vector` existia; não executava busca vetorial. A decisão está registrada em `PLANEJAMENTO.md` §8. Não foi executado contra qualquer banco.

## Critérios concluídos

- [x] O gerador inseguro foi removido; já não há caminho executável para inserir suas fixtures.
- [x] README/plano não apresentam benchmark fictício como recurso ou prova de qualidade.
- [x] Nenhum número sintético é usado para adotar pgvector.
- [x] Benchmark real é escopo separado de P9 (`10b`): corpus real aprovado/rotulado, leitura canônica read-only e projeção em ambiente isolado. Esta tarefa não cria dados de benchmark.
