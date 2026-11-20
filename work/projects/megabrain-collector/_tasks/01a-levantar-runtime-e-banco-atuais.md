---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[p1-—-restabelecer-evidência-de-runtime,-dados-e-release|P1 — Restabelecer evidência de runtime, dados e release]]"
id: cl-current-runtime-baseline-20260929
title: Levantar runtime e banco reais em modo seguro
type: subtask
status: done
priority: high
start: 2026-09-30
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - runtime
  - dba
  - release
  - backlog-2026-09-29
subtaskIds: []
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T23:31:10-03:00
---

# Levantar runtime e banco reais em modo seguro

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[01-estado-runtime-dados-e-release|P1 — Restabelecer evidência de runtime, dados e release]]

## Resultado esperado

Após iniciar a stack com a configuração preservada, registrar versões/imagens, health, ledger migrations, conectividade, contagens agregadas por fonte/categoria/job/knowledge e erros recentes; não consultar banco de forma destrutiva.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite
- [x] Baseline inclui schema/ledger, tabelas e invariantes de coleta versus conhecimento; cada contagem identifica query, instante e ambiente.
- [x] Fixtures P0 ficam limitadas a regressão determinística; não entram como evidência de qualidade/recall do acervo.

- [x] Relatório separa dados atuais do snapshot de 24/09 (47.813 candidatos/4.246 itens de crawl); o estado atual é descrito por status e horário de consulta.
- [x] Não foram emitidos texto-fonte ou API keys; consultas foram read-only e não alteraram dados.
- [x] Infraestrutura levantou; API, Postgres e SearXNG foram observados ativos. Ramo de falha de startup não se aplica.

## Evidência runtime real — 2026-09-30

- Ambiente: Docker Desktop 29.7.2, Postgres 16.13; API `source-collector` e SearXNG ativos. `GET /health` e `/health/ready` retornaram `200` (`ok`/`ready`); `/openapi.json` expôs 46 rotas, 9 de pesquisa. Requisições reais autenticadas: `/v2/research/categories` e `/v2/research/catalog` retornaram 3 categorias e 23 materiais, sem imprimir texto-fonte.
- Snapshot agregado no Postgres em `2026-09-30 18:18:06.994198 UTC`: DB 84 MB; ledger `research-query-links-v1` e `research-query-links-v2`; 40 tabelas públicas; `research_materials=23`, `research_query_runs=8`, `research_query_items=23`; zero materiais sem associação e zero links sem consulta. Consultas executadas: `COUNT(*)` por tabela; `GROUP BY status` em `collection_jobs`, `crawl_queue`, `knowledge_outbox`, `knowledge_extraction_run`; `GROUP BY category,provider,language` com `COUNT(DISTINCT source_url)`, `MIN/median/MAX(length(text))`, truncamentos; contagens anti-join para órfãos; catálogo de extensões `pg_extension`.
- Fila real: `collection_jobs`: 1 completed; `crawl_queue`: 3.095 completed, 1.151 archived; nenhum queued/running. `knowledge_outbox` e `knowledge_extraction_run`: 3.150 completed cada. Porém `entity`, `claim`, `claim_evidence` e `knowledge_evidence` estão vazias: não concluir falha ainda; investigar conversão/materialização em `cl-real-knowledge-batch-20260929` e `cl-extractor-status-reconcile-20260929`.
- Acervo de pesquisa: 8 enquete / 8 histórias / 7 novela_tropos; 21 blocos via SearXNG e 2 Wikimedia; 18 pt e 5 en; sem truncamento. 8 consultas, todas `search_mode=legacy`, datas entre 28 e 29/09. Corpus pequeno e antigo para prova de qualidade atual; consultar tarefas de busca/discovery e coleta real. Extensões `vector`, `pg_trgm` e `btree_gin`: nenhuma instalada; análise já planejada em `cl-vector-real-benchmark-20260929`.
- Logs SearXNG após startup: falha de registro dos engines opcionais `ahmia` e `torch`, ausência de `limiter.toml` e warning sem X-Forwarded-For/X-Real-IP; serviço permaneceu saudável e Collector pronto. Impedimentos/degradações a acompanhar em `cl-search-diversity-20260929` e `cl-operational-diagnostics-20260929`; busca exploratória ao vivo segue pendente, não declarar cobertura aprovada.
- `pg_dump` anterior preservado em `/tmp/collector-pre-migration-20260930.dump`, mode 0600, 18.089.940 bytes, SHA-256 `a794d6437eadd5f56f25a2e96d4ae4333cc85e4916bf9d17c8db3a296a3c290d`. Nenhum texto-fonte, chave, migration ou dado foi alterado neste levantamento.
- Critérios deste levantamento atendidos; manter `in-progress` até revisão do grupo, sem usar `in-review` criado por mim.

## Revalidação — 2026-10-01 16:42–16:48 -03:00

- Collector da branch `agent/backlog-loop` (`b0e6ee3`) reconstruído e ativo, `/health/ready` 200; OpenAPI 46 paths. PostgreSQL atual com 41 tabelas públicas, `knowledge-integrity-v1` aplicado, `claim_evidence.evidence_id` e `knowledge_evidence.revision_id` NOT NULL.
- API autenticada: 5 categorias, 40 materiais de pesquisa (documentacao 2, enquete 8, historias 16, noticias 7, novela_tropos 7); catálogo paginado 200. `/v2/knowledge/query` sobre sereias retornou `answer=null`, 0 citações, lacuna `entity_or_evidence_missing`; logo material de pesquisa não implica conhecimento factual materializado.
- Backup real `/home/pedroczar/.codex/tmp/megabrain-reconcile-20261001/collector.pgcustom`, SHA-256 `d9ddcf9efbb4b54326848fd8254ef638e9896817c620b2e1f6ac24e6bd4ddd`, restaurado em banco isolado (41 tabelas) e banco temporário removido. Não há evidência de texto/chave no Vault. Baseline revisado; aguarda revisão do grupo.


## Revisão final da subtarefa — 2026-10-01 23:31 -03:00

- Revalidação em Docker atual (Collector commit `43eff64`): `/health` 200, `/health/ready` 200, `/openapi.json` 200 com 48 paths; PostgreSQL ativo com 42 tabelas públicas.
- Consulta agregada somente-leitura: `research_materials=51`, `research_query_runs=31`, `research_query_items=68`, `knowledge_extraction_run=3154`, `knowledge_outbox=3150`; `entity/claim/claim_evidence/knowledge_evidence=0`. Sem conteúdo-fonte nem segredo lido/imprimido.
- Audit trail/logs prévios e critérios de baseline permanecem consistentes; corrigido erro de metadado `progress: 1000` para 100. Não houve alteração de banco.
- **Resultado:** aprovada e `done` como baseline independente. O grupo P1 de runtime/dados/release permanece aberto/bloqueado por 01b; este `done` não declara recovery/release aprovado.
