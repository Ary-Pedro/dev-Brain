---
pm-task: true
projectId: 3pm9jk24mtvrrmkl
parentId:
id: collector-crawl-approval-gate-20260924
title: "Bloco A — crawl obedece gate de aprovação e detecta MIME real"
type: task
status: done
priority: high
start: "2026-09-24"
due: ""
progress: 100
assignees: []
tags: ["crawl", "policy", "correção"]
subtaskIds: []
dependencies: []
createdAt: "2026-09-24T12:00:00-03:00"
updatedAt: "2026-09-24T14:20:00-03:00"
completed: "2026-09-24"
---

Project: [[megabrain-collector|megabrain-collector]]

Achado na auditoria 24/09 (ver `PLANEJAMENTO.md` §23-§24 no repo): `enqueue_inventory()` seleciona domínio `pending` direto e o worker sintetiza `Resource` com `rights_confirmed=True` hardcoded — sem revisão real. `kind` fixo em `html` ignora MIME real da resposta. Correção de comportamento contra o que §3.4/§13 do próprio plano já exigiam, sem decisão arquitetural nova.

## Escopo
- [ ] Estado `approved` real em `exploration_domains` (além de `pending`); `enqueue_inventory()` só enxerga `approved`.
- [ ] Worker usa `resource_id`/policy realmente aprovados; remover sintetização de `rights_confirmed=True`.
- [ ] Revalidar autorização antes do fetch e antes da publicação (fonte pode ser revogada com job em voo).
- [ ] `kind` decidido por `Content-Type` real + metadados + sniffing limitado; extensão de URL só como sinal auxiliar.
- [ ] Testes negativos: domínio `pending`/`rejected`/revogado nunca gera fetch.

Bloqueante para Bloco B ([[bloco-b-pipeline-coleta-para-conhecimento]]) — sem gate real, o que o knowledge worker processaria seria lixo de fonte não revisada.
