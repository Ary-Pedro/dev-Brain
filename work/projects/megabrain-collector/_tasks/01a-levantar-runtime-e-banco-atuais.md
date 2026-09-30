---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-runtime-data-release-20260929"
id: "cl-current-runtime-baseline-20260929"
title: "Levantar runtime e banco reais em modo seguro"
type: "subtask"
status: "in-progress"
priority: "high"
start: "2026-09-30"
due: ""
progress: 100
assignees: ["[[pedro cezar]]"]
tags: ["runtime", "dba", "release", "backlog-2026-09-29"]
subtaskIds: []
dependencies: []
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-30T15:18:00-03:00"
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

- [ ] Relatório distingue observação atual de dados anteriores (por exemplo, baseline 47.813 candidatos/4.246 crawl queue é de 24/09, não estado atual).
- [ ] Não são emitidos texto-fonte, API keys ou dados sensíveis; queries são read-only e sem alteração de estado.
- [ ] Se infra não levantar, resultado informa falha exata e não converte falta de acesso em ausência de dados.

## Evidência runtime real — 2026-09-30

- Ambiente: Docker Desktop 29.7.2, Postgres 16.13; API `source-collector` e SearXNG ativos. `GET /health` e `/health/ready` retornaram `200` (`ok`/`ready`); `/openapi.json` expôs 46 rotas, 9 de pesquisa. Requisições reais autenticadas: `/v2/research/categories` e `/v2/research/catalog` retornaram 3 categorias e 23 materiais, sem imprimir texto-fonte.
- Snapshot agregado no Postgres em `2026-09-30 18:18:06.994198 UTC`: DB 84 MB; ledger `research-query-links-v1` e `research-query-links-v2`; 40 tabelas públicas; `research_materials=23`, `research_query_runs=8`, `research_query_items=23`; zero materiais sem associação e zero links sem consulta. Consultas executadas: `COUNT(*)` por tabela; `GROUP BY status` em `collection_jobs`, `crawl_queue`, `knowledge_outbox`, `knowledge_extraction_run`; `GROUP BY category,provider,language` com `COUNT(DISTINCT source_url)`, `MIN/median/MAX(length(text))`, truncamentos; contagens anti-join para órfãos; catálogo de extensões `pg_extension`.
- Fila real: `collection_jobs`: 1 completed; `crawl_queue`: 3.095 completed, 1.151 archived; nenhum queued/running. `knowledge_outbox` e `knowledge_extraction_run`: 3.150 completed cada. Porém `entity`, `claim`, `claim_evidence` e `knowledge_evidence` estão vazias: não concluir falha ainda; investigar conversão/materialização em `cl-real-knowledge-batch-20260929` e `cl-extractor-status-reconcile-20260929`.
- Acervo de pesquisa: 8 enquete / 8 histórias / 7 novela_tropos; 21 blocos via SearXNG e 2 Wikimedia; 18 pt e 5 en; sem truncamento. 8 consultas, todas `search_mode=legacy`, datas entre 28 e 29/09. Corpus pequeno e antigo para prova de qualidade atual; consultar tarefas de busca/discovery e coleta real. Extensões `vector`, `pg_trgm` e `btree_gin`: nenhuma instalada; análise já planejada em `cl-vector-real-benchmark-20260929`.
- Logs SearXNG após startup: falha de registro dos engines opcionais `ahmia` e `torch`, ausência de `limiter.toml` e warning sem X-Forwarded-For/X-Real-IP; serviço permaneceu saudável e Collector pronto. Impedimentos/degradações a acompanhar em `cl-search-diversity-20260929` e `cl-operational-diagnostics-20260929`; busca exploratória ao vivo segue pendente, não declarar cobertura aprovada.
- `pg_dump` anterior preservado em `/tmp/collector-pre-migration-20260930.dump`, mode 0600, 18.089.940 bytes, SHA-256 `a794d6437eadd5f56f25a2e96d4ae4333cc85e4916bf9d17c8db3a296a3c290d`. Nenhum texto-fonte, chave, migration ou dado foi alterado neste levantamento.
- Critérios deste levantamento atendidos; manter `in-progress` até revisão do grupo, sem usar `in-review` criado por mim.
