---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: collector-discovery-gap-priority-20260924
title: Bloco F — Discovery (parar de maximizar URLs, priorizar ganho de conhecimento)
type: task
status: done
priority: medium
start: 2026-09-24
due: ""
progress: 100
assignees: []
tags:
  - arquitetura
  - discovery
  - refactor
subtaskIds: []
dependencies:
  - "[[bloco-e-quality|Bloco E — Quality (ExtractionQuality como parte do dado e do controle de fluxo)]]"
createdAt: 2026-09-24T18:35:00-03:00
updatedAt: 2026-09-24T18:45:00-03:00
completed: 2026-09-24
---

Project: [[megabrain-collector|megabrain-collector]]

`PLANEJAMENTO.md` §32 F: "Parar de maximizar URLs e priorizar ganho de
conhecimento."

## Escopo
- [x] `discovery.add_search_candidates()`: dedupe por domínio dentro do lote,
  domínios novos priorizados sobre domínios já catalogados, `score` real
  em vez de constante `0`.
- [x] `discovery.pending_gap_queries()`: lê `query_session` (gravado por
  `knowledge.gap_query()`/`log_query_session()`, §9.2) e filtra gaps já
  virados `topic_profile` — fecha o loop gap → discovery sem
  auto-escalonamento.

## Fora de escopo nesta rodada
- Endpoint admin novo (`GET /v2/admin/gap-queries`) para
  `pending_gap_queries()` — função pronta, sem consumidor real pedindo a
  rota agora.
- Ranking por relevância semântica de texto — único sinal usado é novidade
  de domínio, sinal concreto disponível hoje sem modelo/heurística de texto.

Mesmo princípio dos Blocos C/D/E: não inventar abstração/consumidor
especulativo.

## Entrega (24/09)
- `collector/discovery.py`: `add_search_candidates()` reescrito (dedupe +
  ranking por novidade de domínio); `pending_gap_queries()` novo.
- Testes: `tests/test_discovery.py` (+3 casos: prioriza domínio novo, dedupe
  intra-lote, `pending_gap_queries` exclui gap já coberto por profile).
  Suite completa: 360 passed, 25 skipped, mesma falha pré-existente não
  relacionada.
