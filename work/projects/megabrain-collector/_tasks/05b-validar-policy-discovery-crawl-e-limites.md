---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-discovery-coverage-20260929"
id: "cl-discovery-policy-20260929"
title: "Validar policy de discovery/crawl e limites por origem"
type: "subtask"
status: "backlog"
priority: "medium"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["discovery", "sources", "governance", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-source-coverage-map-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Validar policy de discovery/crawl e limites por origem

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[05-discovery-cobertura-e-politica-de-origens|P2 — Ampliar cobertura com descoberta genérica e governada]]

## Resultado esperado

Checar gates de domínio, redirects, DNS/SSRF, quotas, taxa, recusa e browser isolado nos fluxos atualmente alterados, sem ampliar crawling sem autorização.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Candidatos descobertos permanecem pendentes até aprovação da policy apropriada.
- [ ] Teste real/controlado usa domínio autorizado e quota definida; não ignora robots/escopo ou controles implementados.
- [ ] Bloqueios e recusas têm razão auditável e não viram loop de retry.
