---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[02-contrato-api-e-integracao-editorial|P1 — Garantir contrato de API claro e confiável para MegaBrain]]"
id: cl-api-docs-sync-20260929
title: Sincronizar contrato, OpenAPI, README e Postman
type: subtask
status: done
priority: high
start: 2026-10-01
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - api
  - integracao
  - contratos
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[02a-validar-endpoints-escopos-e-paginacao|Validar endpoints, auth scopes, paginação e erros]]"
  - "[[02b-busca-combinada-e-limites-de-descoberta|Validar busca combinada local + exploratória e limites]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T12:30:00-03:00
---

# Sincronizar contrato, OpenAPI, README e Postman

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[02-contrato-api-e-integracao-editorial|P1 — Garantir contrato de API claro e confiável para MegaBrain]]

## Resultado esperado

Validar documentação contra handlers/schema em execução, incluindo a integração MegaBrain, limites e rotas legadas; não duplicar explicações inconsistentes.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Exemplos executáveis correspondem à API atual e incluem auth scope e erro esperado.
- [x] Documentação diferencia ler acervo salvo de pesquisar/crawl; fluxo do MegaBrain não usa endpoint de escrita indevido.
- [x] Compatibilidade e descontinuação têm política/teste e consumidores identificados.


## Evidência — 2026-10-01 (commit f14ee03 em agent/contract)

- OpenAPI: escopo por operação (ver 02a) e `description` de `POST /v2/knowledge/query` (`collector/api.py` ~l.836) e `GET /v2/knowledge/search` (~l.792).
- `docs/megabrain-integration.md`: novas seções "Consultar conhecimento extraído" (l.89), "Escopos, paginação e erros" (l.115, tabela status/`code`/retry) e "Compatibilidade e descontinuação" (l.133, rota x consumidor x política). Já separavam ler acervo (`catalog`/`categories`/`resolve`, `read`) de pesquisar/crawl (`candidates/search` `collect` em todos os modos).
- README: linha "Conhecimento" aponta para o envelope e nota sobre escopo por operação (`README.md` ~l.209 e logo abaixo da tabela de API).
- Postman: `research_run_id` era usado em 2 requisições sem estar declarado; agora declarado. Descrição do `POST /v2/knowledge/query` com escopo e erros.
- Testes novos que impedem divergência: `tests/test_postman_collection.py:59` (cada request usa a variável de token do escopo do OpenAPI: reader/collect/admin), `:74` (toda `{{var}}` é declarada ou definida por script), `tests/test_api_contract.py:197` (todo `code` de erro emitido aparece no doc), `tests/test_knowledge_query_contract.py:124` (todo campo do envelope aparece no doc). Já existente: `tests/test_postman_collection.py:25` (toda operação do OpenAPI existe no Postman).
- Consumidores identificados: MegaBrain (leitor antigo usa `limit=200` em `GET /v2/research/materials`, coberto por `tests/test_research_materials.py:547-555`) e `scripts/dashboard.py` (`/v2/admin/crawl-queue`, `/v2/admin/exploration-domains`, `/v2/changes`). Nenhuma rota está `deprecated` no OpenAPI.
- Suíte: 477 passed, 26 skipped, 2 failed pré-existentes (`tests/test_repository.py`).
- **Pendente / decisão do proprietário:** (1) "fluxo do MegaBrain não usa endpoint de escrita indevido" só pôde ser afirmado do lado do Collector (matriz de escopos + doc). Auditar o código do cliente MegaBrain (outro repositório, fora do meu worktree) para confirmar que usa `candidates/search` com chave `collect` e `catalog`/`resolve` com `read`. (2) "Exemplos executáveis": validei exemplos do Postman contra o OpenAPI/handlers por teste; não os executei contra o runtime real (sem docker/segredos nesta frente). (3) Data/política de remoção das rotas legadas (`/v2/research/search`, `GET /v2/research/materials`) não está decidida; o doc declara que não há data e que remoção exige nova versão/rota.

## Review final — 2026-10-01 (orquestrador)
- **Critério 2 fechado por auditoria do cliente:** `radar/collector.py` usa leitura (`GET /v2/research/categories|catalog`, `POST` de resolução de IDs) com `read` e só escreve em `POST /v2/research/candidates/search` (`collect`, pesquisa explícita, documentada em `docs/megabrain-integration.md:50`). O legado `GET /v2/research/materials` ainda é consumido (`story_research.py:181`, `research_routes.py:37`); `POST /v2/research/search` não tem chamador no fluxo atual. Doc marca ambos “legado compatível” (`:137`).
- Suíte 477 passed; Postman agora declara `research_run_id` e o token bate com o escopo OpenAPI (2 testes novos).
- Pendências aceitas: exemplos validados por teste, não por execução em runtime; data de remoção das rotas legadas é decisão do proprietário; lint de import em `tests/test_postman_collection.py`.
