---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[06-idempotencia-frescor-e-reavaliacao|P1/P2 — Fechar idempotência, retry e política de freshness]]"
id: cl-job-idempotency-20260929
title: Garantir idempotência dos dois fluxos de jobs
type: subtask
status: done
priority: high
start: 2026-09-30T23:45:42-03:00
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - jobs
  - idempotencia
  - freshness
  - backlog-2026-09-29
subtaskIds: []
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T02:10:00-03:00
---

# Garantir idempotência dos dois fluxos de jobs

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[06-idempotencia-frescor-e-reavaliacao|P1/P2 — Fechar idempotência, retry e política de freshness]]

## Resultado esperado

Validar stable idempotency keys em jobs de sources registradas e crawl queue separadamente, incluindo timeout/restart/lease expirada.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Repetição da mesma solicitação não cria duplicata de documento/revisão/claim.
- [x] Os fluxos continuam separados; retry de crawl não injeta resource pelo adapter inadequado.
- [x] Status e erro ficam observáveis e permitam retomar sem executar operações duplicadas.

## Evidência (worktree `projeto/.worktrees/collector-secops`, branch `agent/secops`, 30/09)

Commits: `28651fd`, `cf8f18e`. Suíte: 454 passed, 26 skipped, 2 failed pré-existentes (`tests/test_repository.py`). Os 26 skips incluem `tests/test_postgres.py` (sem PG local): fluxo de `collection_jobs` NÃO foi reexecutado, só lido.

**Fluxos separados**: jobs de fontes registradas = `collection_jobs` + `jobs.run_one` -> `collections_v2` (`collector/jobs.py`); crawl = `crawl_queue` + `crawl_loop` -> `web.extract` (`collector/api.py:349-385`). Tabelas, workers e adapters distintos; crawl não passa por adapter de fonte.

**Registered sources** (leitura): `UNIQUE(consumer_id,request_key)` + `request_hash` divergente -> 409 (`jobs.py:enqueue`, `postgres.sql:61`); lease 45s com token, `assert_lease`/`fail` impedem worker obsoleto de ACK/publicar (`jobs.py`), max 3 tentativas, deadline; cobertos por `tests/test_postgres.py:204,223,271`.

**Crawl**: `url UNIQUE` + upsert condicional (`crawl_queue.py enqueue_inventory`); lease 90s devolve a mesma linha à fila (`claim`). Teste novo `tests/test_discovery.py:263` (lease expira -> mesma linha, segundo enqueue = 0, ACK tardio não reabre).

**ACHADO (alta p/ integridade, corrigido)**: `knowledge_extraction_run` tem índice único (revision, extractor, prompt, schema). Run `failed` (ou `running` órfão após crash) fazia `extract_and_persist` retornar `already_processed` (`knowledge_extraction.py` antes ~L287-292) e o outbox dava ACK -> extração nunca refeita, sem erro. Agora (`knowledge_extraction.py:292-318`): `failed` ou `running` > `RUN_STALE_SECONDS` (900s) é reassumido na mesma linha com `attempt+1`; `completed`/`running` recente continua no-op. Orçamento LLM passa a somar `attempt` (`:138`), então retry não fura o teto. Testes: `test_knowledge_extraction.py:428,457,471`.

**Lacunas abertas (decisão do proprietário)**
1. (média) `crawl_queue.finish` (`crawl_queue.py:253`) filtra só `status='running'`, sem token de lease: worker com lease expirada pode dar ACK/erro na execução do novo dono. Não duplica documento (journal dedupe por revisão), mas troca estado. Correção exige coluna `lease_token` (migração em `postgres.sql`); `claim` SQLite devolve `attempts` pré-incremento, então fence por `attempts` não serve.
2. (média/baixa) Retry após falha PARCIAL dentro de `extract_and_persist`: claims são deduplicadas (`find_claim`), mas `knowledge_evidence`/`claim_evidence` e observation/event/assessment podem duplicar (insert com uuid novo, `knowledge_records.py:219`). Falhas típicas (LLM/JSON) ocorrem antes de qualquer escrita; fechar de vez pede unidade de trabalho transacional ou chave natural.
3. `RUN_STALE_SECONDS=900` é escolha minha (> timeout 60s x cadeia); confirmar.

## Review final — 2026-10-01 (orquestrador)
- **Validado:** 457 passed; testes de retry/dedupe rodados também em **PostgreSQL descartável** (cada teste em schema limpo): chain/budget/egress/retry parcial/`failed` reassumida passaram. `tests/test_postgres.py` no PG descartável: 16 passed / 10 failed, **idênticos antes e depois** das mudanças (ver 01b).
- **Lacunas abertas da secops fechadas na revisão:**
  1. Falha parcial → retry duplicava evidência/observation/event/assessment. Agora `add_evidence`, `record_observation`, `record_event`, `record_assessment` e `knowledge.add_evidence` deduplicam por chave natural dentro da transação (`knowledge_records.py`, `knowledge.py`). Teste `test_retry_after_partial_failure_does_not_duplicate_evidence_or_records` (run 2 tentativas, 1 observation, 1 event, 2 evidences).
  2. ACK de worker com lease expirada em `crawl_queue.finish`: fence por `lease_attempt` (sem migração); SQLite agora devolve `attempts` pós-incremento como o `RETURNING` do PostgreSQL (teste antigo que cravava `0` foi corrigido). `api.py` passa `lease_attempt`.
- `RUN_STALE_SECONDS=900` confirmado (> timeout 60s × cadeia de provedores).
