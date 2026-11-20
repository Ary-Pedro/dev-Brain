---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[10-projecoes-vetoriais-grafo-cache|P9 — Prototipar projeções opcionais sem tocar a fonte da verdade]]"
id: cl-vector-real-benchmark-20260929
title: Benchmark vetorial com conhecimento real autorizado
type: subtask
status: blocked
priority: medium
start: ""
due: ""
progress: 20
assignees:
  - "[[pedro cezar]]"
tags:
  - vector-search
  - data-quality
  - benchmark
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[03b-materializar-lote-real-com-evidencias|Materializar lote real autorizado com evidências]]"
  - "[[04a-amostrar-e-rotular-conhecimento-real|Amostrar e rotular conhecimento real]]"
  - "[[07d-proteger-benchmark-de-busca|Remover benchmark sintético que gravava no banco]]"
  - "[[10a-contrato-de-projecoes-e-selecao-vetorial|Definir contrato, ciclo de vida e opções do protótipo]]"
  - "[[01b-aplicar-migrations-e-ensaiar-rollback|Aplicar migrations aditivas e ensaiar backup/restore/rollback]]"
createdAt: 2026-09-29T13:47:00-03:00
updatedAt: 2026-10-02T15:25:00-03:00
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

## Execução — bloqueio factual — 2026-10-02

- Gate P1–P8 conferido no Vault: restore/rollback (`01b`) continua bloqueado; lote real completo (`03b`) segue bloqueado porque não existem Observation/Event/Assessment sustentados por fonte apropriada no banco real. Duas claims reais de IoT não fornecem corpus rotulado de evidências diversas para avaliar recall/precision.
- Não instalei pgvector, não gerei embeddings, não enviei texto para serviço externo e não escrevi no PostgreSQL canônico. O benchmark protocolado exige corpus humano rotulado e clone isolado; sem isso, qualquer métrica seria falsa.
- Bloqueio concreto: concluir `01b` e produzir lote/corpus real elegível com revisão humana; sem data ou fonte fabricada.
