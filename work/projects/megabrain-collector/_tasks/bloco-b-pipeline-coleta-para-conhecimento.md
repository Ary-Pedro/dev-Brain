---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: collector-knowledge-extraction-pipeline-20260924
title: Bloco B — pipeline automático documento → claim/evidência
type: task
status: done
priority: high
start: 2026-09-24
due: ""
progress: 100
assignees: []
tags:
  - knowledge
  - llm
  - pipeline
  - arquitetura
subtaskIds: []
dependencies:
  - "[[bloco-a-crawl-obedece-gate-de-aprovacao|Bloco A — crawl obedece gate de aprovação e detecta MIME real]]"
createdAt: 2026-09-24T12:00:00-03:00
updatedAt: 2026-09-24T14:35:00-03:00
completed: 2026-09-24
---

Project: [[megabrain-collector|megabrain-collector]]

Achado na auditoria 24/09: `knowledge.save_claim` só é chamado em rota admin manual e testes — nunca a partir do crawl real. B1/B4 do `PLANEJAMENTO.md` estão prontos como modelo de dados/função, mas nunca foram ligados à ingestão. Decisões fechadas com o operador (ver `PLANEJAMENTO.md` §24 no repo).

## Decisões fechadas
- Extrator principal = **LLM** (`LLMExtractor`), não heurística. Heurística fica reservada a IDs/datas/DOI/URL/MIME/hash e validação (`RuleExtractor` = testes/fallback).
- Interface `KnowledgeExtractor` com as duas implementações.
- **Assíncrono, fora do crawl worker**: commit de `document_revision` grava evento outbox (`knowledge.extract`, `revision_id`) na mesma transação; worker de knowledge separado consome, com `pending/running/completed/failed` + `attempt/lease/deadline/retry/fencing` (mesmo padrão de `collection_jobs`).
- LLM nunca grava claim direto — devolve candidato estruturado; validação determinística depois (schema → `evidence.quote` existe literalmente no doc → entidade/alias resolvida → fingerprint dedup → contexto válido → persiste). Citação que não bate no texto: `REJECTED, reason=evidence_not_found`.
- Nova entidade `knowledge_extraction_run` (auditoria completa revision→extraction_run→model/prompt→claim→evidence).
- Idempotência de execução: `revision_id + extractor_version + prompt_version + schema_version`.
- Idempotência de claim: fingerprint `subject_id + predicate + object_normalized + context_normalized`.
- Extractor e resolver separados — resolver reaproveita `collector/knowledge.py` já existente.

## Escopo
- [x] Migration `knowledge_extraction_run` (aditiva).
- [x] Outbox event no commit de `document_revision`.
- [x] Worker de knowledge extraction (lease/retry/fencing).
- [x] Interface `KnowledgeExtractor` + `RuleExtractor` (testável sem custo de LLM).
- [x] `LLMExtractor` real com schema estruturado.
- [x] Validação/evidence binding (rejeita citação inventada).
- [x] Dedup/fingerprint de claim.
- [x] Disparo do resolver existente (`supports/challenges/updates/corrects/not_comparable/same_claim`).
- [x] 3 fixtures de aceite: (1) claim simples; (2) segunda claim `updates` a primeira, histórico preservado; (3) entidade homônima não funde automaticamente.

## Entrega (24/09)
- `collector/journal.py`: tabela `knowledge_outbox` criada junto de `changes`/`revoked`; `publish()` insere um evento por revision nova, na mesma transação; `get_document()` novo para o worker ler o texto da revision.
- `collector/knowledge_outbox.py`: fila durável dual-backend (mesmo padrão lease/attempt/backoff de `crawl_queue.py`) — `claim()`/`finish()`/`stats()`.
- `collector/knowledge_extraction.py`: `KnowledgeExtractor` (Protocol), `RuleExtractor` (heurística determinística empresa+projeto+data, usada nos testes), `LLMExtractor` (client injetável, falha fechado sem configuração), `extract_and_persist()` orquestra validação de evidência → resolução de entidade → dedup por fingerprint → `knowledge.save_claim`/`add_evidence` → `knowledge_relations.save_relation` contra claims anteriores do mesmo subject/predicate. Idempotência via `knowledge_extraction_run` (índice único `revision_id+extractor+prompt_version+schema_version`).
- `collector/knowledge.py`: novas `find_claim()` (fingerprint), `add_evidence()`, `claim_ids_for_subject_predicate()` — reaproveitadas pelo pipeline, sem duplicar a lógica de entidade/claim já existente.
- `collector/api.py`: `knowledge_loop()` (4 workers assíncronos) na lifespan, drena `knowledge_outbox` chamando `knowledge_extraction.extract_and_persist`.
- `collector/postgres.sql` + `collector/migrate_sqlite.py`: `knowledge_outbox`/`knowledge_extraction_run` registradas para Postgres e para a migração offline.
- Testes: `tests/test_knowledge_extraction.py` (8 casos) — outbox na mesma transação, sem duplicar em publish redundante, claim+evidência+entidade, `updates` vía relação automática sem apagar claim anterior, homônimos de empresas diferentes não fundem, citação fabricada é `rejected` (nunca persiste), redelivery idempotente, integração ponta a ponta via `TestClient`.
- Suite completa: 342 passed, 25 skipped, mesma falha pré-existente e não relacionada em `test_repository.py::test_actual_repository_gates` (diretório externo `.kilo/worktrees/dour-carver`).
- Nota: o resolver existente (`knowledge_relations.decide()`) não tem um tipo de relação `updates` literal — mesmo subject/predicate com objeto diferente já cai em `challenges` com justificativa; não foi adicionado tipo novo ao resolver (fora do escopo desta rodada, nenhuma decisão do operador pedia isso).

## Ressalva de reconciliação — 2026-09-30
Entrega de 24/09 = infraestrutura (outbox, run idempotente, validação de evidência, fixtures determinísticas). Em runtime o worker usa só `RuleExtractor` e `LLMExtractor` não está ligado; o banco real tem 0 claims. Não tratar este bloco como prova de materialização real — ver [[03a-reconciliar-extractor-worker-e-documentacao]] e [[03b-materializar-lote-real-com-evidencias]].

## Fora de escopo nesta rodada
pgvector, MongoDB, Graphiti, Redis, segunda fila genérica, UI nova, release/empacotamento, LGPD (decisão do operador, entram depois).

Depende de [[bloco-a-crawl-obedece-gate-de-aprovacao]].
