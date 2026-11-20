---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: collector-crawl-approval-gate-20260924
title: Bloco A — crawl obedece gate de aprovação e detecta MIME real
type: task
status: done
priority: high
start: 2026-09-24
due: ""
progress: 100
assignees: []
tags:
  - crawl
  - policy
  - correção
subtaskIds: []
dependencies: []
createdAt: 2026-09-24T12:00:00-03:00
updatedAt: 2026-09-24T14:20:00-03:00
completed: 2026-09-24
---

Project: [[megabrain-collector|megabrain-collector]]

Achado na auditoria 24/09 (ver `PLANEJAMENTO.md` §23-§24 no repo): `enqueue_inventory()` seleciona domínio `pending` direto e o worker sintetiza `Resource` com `rights_confirmed=True` hardcoded — sem revisão real. `kind` fixo em `html` ignora MIME real da resposta. Correção de comportamento contra o que §3.4/§13 do próprio plano já exigiam, sem decisão arquitetural nova.

## Escopo
- [x] Estado `approved` real em `exploration_domains` (além de `pending`); `enqueue_inventory()` só enxerga `approved`.
- [x] Worker usa `resource_id`/policy realmente aprovados; remover sintetização de `rights_confirmed=True`.
- [x] Revalidar autorização antes do fetch e antes da publicação (fonte pode ser revogada com job em voo).
- [x] `kind` decidido por `Content-Type` real + metadados + sniffing limitado; extensão de URL só como sinal auxiliar.
- [x] Testes negativos: domínio `pending`/`rejected`/revogado nunca gera fetch.

Bloqueante para Bloco B ([[bloco-b-pipeline-coleta-para-conhecimento]]) — sem gate real, o que o knowledge worker processaria seria lixo de fonte não revisada.

## Entrega (24/09)
- `collector/discovery.py`: tabela `exploration_domain_review` + `review_domain()` + `domain_policy()`.
- `collector/crawl_queue.py`: `enqueue_inventory()` faz JOIN em `status='approved'`.
- `collector/api.py`: novo endpoint `POST /v2/admin/exploration-domains/{domain}/review`; `crawl_loop` reescrito para carregar policy real, revalidar antes/depois do fetch, chamar `extract(..., auto_kind=True)`.
- `collector/web.py`: `detect_kind()` mapeia `Content-Type` real → parser; MIME não suportado nega explicitamente.
- Testes: `tests/test_discovery.py` (gate + validação de aprovação), `tests/test_registry.py::test_crawl_loop_respects_approval_gate_and_detects_real_mime` (integração ponta a ponta).
- Suite completa: 334 passed, 25 skipped. Único item não verde é `tests/test_repository.py::test_actual_repository_gates`, que falha por um diretório externo (`.kilo/worktrees/dour-carver`) não relacionado a este trabalho — falha reproduzida até no `main` limpo antes desta mudança.
