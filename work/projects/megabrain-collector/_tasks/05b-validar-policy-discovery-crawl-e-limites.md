---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[05-discovery-cobertura-e-politica-de-origens|P2 — Ampliar cobertura com descoberta genérica e governada]]"
id: cl-discovery-policy-20260929
title: Validar policy de discovery/crawl e limites por origem
type: subtask
status: blocked
priority: medium
start: 2026-10-01
due: ""
progress: 70
assignees:
  - "[[pedro cezar]]"
tags:
  - discovery
  - sources
  - governance
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[05a-mapear-cobertura-de-origens-e-formatos|Mapear cobertura de fontes, formatos e lacunas]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T11:40:00-03:00
---

# Validar policy de discovery/crawl e limites por origem

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[05-discovery-cobertura-e-politica-de-origens|P2 — Ampliar cobertura com descoberta genérica e governada]]

## Resultado esperado

Checar gates de domínio, redirects, DNS/SSRF, quotas, taxa, recusa e browser isolado nos fluxos atualmente alterados, sem ampliar crawling sem autorização.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Candidatos descobertos permanecem pendentes até aprovação da policy apropriada.
- [ ] Teste real/controlado usa domínio autorizado e quota definida; não ignora robots/escopo ou controles implementados.
- [x] Bloqueios e recusas têm razão auditável e não viram loop de retry.

## Validação — 2026-10-01
**Critério 1 (pendente até aprovação) — [x]:** `tests/test_discovery.py:51` (semente de operador = 1 candidato `pending` por domínio https), `:140` (`test_domain_inventory_never_enqueues_unapproved_domains`), `:172` (pesquisa pontual respeita veto explícito sem aprovar pendente). Dado real: 50.024 candidatos `pending`, 1 `rejected`, 0 domínios em `exploration_domain_review` — nada foi autoaprovado (05a).
**Critério 3 (recusa auditável, sem loop de retry) — [x]:** `crawl_queue.finish` trata `policy_denied` como terminal (`collector/crawl_queue.py`, `terminal = error is None or error == "policy_denied" or attempts >= MAX_ATTEMPTS`); `tests/test_discovery.py:237` (esgotamento é terminal e só o operador reenfileira) e `:290` (falhas sem aprovação vão para `archived`, histórico preservado). Real: 746 `policy_denied` arquivados com `last_error` e `checkpoint=policy_denied_archived`, zero em `queued/running`.
**SSRF/redirect/DNS/robots/browser (testes unitários passando):** `tests/test_web_resources.py:255` robots veta antes do fetch, `:332` rejeita redirect/compressão/estouro de bytes, `:354,:367` URL inválida/redirect de robots antes da página, `:383` DNS privado/misto rejeitado, `:398` recurso expirado é `policy_denied`, `:292` broker de browser indisponível é explícito.
**Critério 2 — NÃO cumprido, motivo do `blocked`:** o teste real/controlado exige **um domínio aprovado pelo proprietário** (finalidade + direitos confirmados) e uma quota definida; hoje há 0 aprovados e a política proíbe autoaprovação. Ação do proprietário: aprovar 1 domínio de baixo risco e definir quota (ex.: 20 URLs, 1 req/10 s) via `POST /v2/admin/exploration-domains/{domain}/review`; depois reexecutar com probe de crawl e registrar robots/rate/redirect observados.
