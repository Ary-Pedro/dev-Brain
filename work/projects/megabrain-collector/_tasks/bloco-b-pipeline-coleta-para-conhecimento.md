---
pm-task: true
projectId: 3pm9jk24mtvrrmkl
parentId:
id: collector-knowledge-extraction-pipeline-20260924
title: "Bloco B — pipeline automático documento → claim/evidência"
type: task
status: done
priority: high
start: "2026-09-24"
due: ""
progress: 100
assignees: []
tags: ["knowledge", "llm", "pipeline", "arquitetura"]
subtaskIds: []
dependencies: ["collector-crawl-approval-gate-20260924"]
createdAt: "2026-09-24T12:00:00-03:00"
updatedAt: "2026-09-24T14:35:00-03:00"
completed: "2026-09-24"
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
- [ ] Migration `knowledge_extraction_run` (aditiva).
- [ ] Outbox event no commit de `document_revision`.
- [ ] Worker de knowledge extraction (lease/retry/fencing).
- [ ] Interface `KnowledgeExtractor` + `RuleExtractor` (testável sem custo de LLM).
- [ ] `LLMExtractor` real com schema estruturado.
- [ ] Validação/evidence binding (rejeita citação inventada).
- [ ] Dedup/fingerprint de claim.
- [ ] Disparo do resolver existente (`supports/challenges/updates/corrects/not_comparable/same_claim`).
- [ ] 3 fixtures de aceite: (1) claim simples; (2) segunda claim `updates` a primeira, histórico preservado; (3) entidade homônima não funde automaticamente.

## Fora de escopo nesta rodada
pgvector, MongoDB, Graphiti, Redis, segunda fila genérica, UI nova, release/empacotamento, LGPD (decisão do operador, entram depois).

Depende de [[bloco-a-crawl-obedece-gate-de-aprovacao]].
