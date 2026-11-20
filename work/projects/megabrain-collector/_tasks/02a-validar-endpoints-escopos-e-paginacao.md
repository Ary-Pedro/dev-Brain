---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[02-contrato-api-e-integracao-editorial|P1 — Garantir contrato de API claro e confiável para MegaBrain]]"
id: cl-api-contract-runtime-20260929
title: Validar endpoints, auth scopes, paginação e erros
type: subtask
status: done
priority: high
start: 2026-09-30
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
  - "[[01c-readiness-e-smoke-cruzado|Validar readiness cruzada Collector ↔ MegaBrain]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T12:30:00-03:00
---

# Validar endpoints, auth scopes, paginação e erros

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[02-contrato-api-e-integracao-editorial|P1 — Garantir contrato de API claro e confiável para MegaBrain]]

## Resultado esperado

Percorrer endpoints narrativos e de conhecimento atuais, incluindo categories/catalog/candidates/search/materials resolve e compatibilidade legacy; revisar cursor, limite, 401/403/404/429/5xx.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Cada rota declara read/collect/admin e mutações observáveis; teste real não usa chave admin para operação de leitura.
- [x] Paginação/cursor e limite têm cobertura de ponta a ponta; nenhum bloco é descartado silenciosamente.
- [x] Erros são estáveis e explicam retry/falha sem expor credencial ou corpo sensível.


## Evidência — 2026-10-01 (branch agent/contract, worktree collector-contract)

- Escopo declarado no contrato: `collector/auth.py:89-90` usa `Security(bearer, scopes=[scope])`, então o OpenAPI passa a trazer `security: HTTPBearer [read|collect|admin]` por operação (antes só `[]`). Verificado com `create_app().openapi()`: 49 operações, todas com um escopo, exceto `/health` e `/health/ready` (públicas).
- `tests/test_api_contract.py:57` (`test_every_route_declares_one_scope_and_mutations_match_it`): toda rota declara escopo; `/v2/admin/*` ⇔ `admin`; escrita só em `collect`/`admin`, exceto os dois POST de leitura (`/v2/knowledge/query`, `/v2/research/materials/resolve`).
- `tests/test_api_contract.py:73` (matriz): para cada operação, sem token = 401, e chaves com **apenas** um dos outros escopos = 403 (admin não lê, collect não lê, read não coleta); GET com o escopo certo não dá 401/403. Nenhuma chave admin usada para leitura.
- Mutação observável em rota `read`: `GET /v2/knowledge/search` grava sessão de auditoria na 1ª página (`collector/api.py:792-798`, descrito na `description` da rota e em `docs/megabrain-integration.md:115+`).
- Paginação: `tests/test_api_contract.py:129` força `MAX_PAGE_BYTES=1500`, pede `limit=5` em `/v2/research/catalog` e percorre via `next_cursor` até `null`: >1 página, 5 blocos, nenhum perdido nem repetido. `:166` percorre `/v2/curated-content` (cursor, `limit=101` → 422). `:190` `/v2/changes` rejeita `after<0`, `limit` 0/51 e source desconhecida com 422 (sem clamp silencioso). Já existentes: `tests/test_research_materials.py:466-585` (cursor longo, legado 101–200, cursor inválido).
- Erros: `collector/api.py:497-514` ganhou `not_found`(404), `conflict`(409), `invalid_request`(422 de rota; o detalhe da exceção não é mais repassado), `service_unavailable`(503 + `Retry-After: 15`); 401/403/429/500/413 já existiam. `tests/test_api_contract.py:92` e `:120` verificam código, `WWW-Authenticate`, `Retry-After`, que o cursor enviado não é ecoado e que o corpo tem só `{code,message}`. Tabela de retry em `docs/megabrain-integration.md:115-131`.
- Testes: `uv run --frozen --extra test pytest -q -p no:cacheprovider` -> 477 passed, 26 skipped, 2 failed (os 2 pré-existentes de `tests/test_repository.py` por causa do worktree). Commits: 92d90fa (escopos/erros/teste), f14ee03 (docs).
- Limites desta validação: tudo via TestClient/SQLite; não houve chamada ao runtime real nem ao PostgreSQL (`503` por falta de persistência foi testado, `5xx` de banco real não). 429 de quota já coberto em `tests/test_access_keys.py`.
- Efeito colateral a revisar: a resposta 422 de rotas de pesquisa deixou de devolver o texto de `ValueError` (era descartado de qualquer forma pelo handler de `HTTPException`, que já respondia `http_error`); o código mudou de `http_error` para os códigos acima. Clientes que testavam `code=="http_error"` para 404/409/422/503 precisam ajustar — nenhum consumidor interno encontrado no repo.

## Review final — 2026-10-01 (orquestrador)
Suíte do branch `agent/contract` reexecutada: 477 passed / 26 skipped / 2 failed (só `test_repository.py`, artefato de worktree). Diff de `auth.py`/`api.py` lido: `Security(bearer, scopes=[scope])` publica o escopo no OpenAPI; novos códigos de erro (`not_found`, `conflict`, `invalid_request`, `service_unavailable`). **Compatibilidade conferida:** o cliente MegaBrain (`workers/megabrain/radar/collector.py`) decide por status HTTP (`== 201/200`, `429`, `>= 500`) e nunca lê o código textual `http_error`; mudança segura. Mesclado em `agent/backlog-loop` (fast-forward, `f14ee03`). Lint: o legado de `api.py` (E402/E701) é anterior.
