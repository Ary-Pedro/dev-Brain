---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-optional-projections-p9-20260929"
id: "cl-graph-cache-measurement-20260929"
title: "Medir necessidade real de grafo e cache"
type: "subtask"
status: "backlog"
priority: "low"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["graph", "cache", "performance", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-worker-performance-audit-20260929", "cl-projection-contract-20260929"]
createdAt: "2026-09-29T13:47:00-03:00"
updatedAt: "2026-09-29T13:47:00-03:00"
---

# Medir necessidade real de grafo e cache

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[10-projecoes-vetoriais-grafo-cache|P9 — Prototipar projeções opcionais sem tocar a fonte da verdade]]

## Critérios de aceite

- [ ] Grafo só é comparado se consultas multi-salto reais excederem SLO ou se SQL ficar comprovadamente difícil de manter; SQL e relation tables continuam canônicos.
- [ ] Cache só é comparado com workload real de repetição e custo; chave inclui query/filtros/tenant/permissão/idioma/as_of/versão/knowledge epoch.
- [ ] Invalidação é provada para nova revision, correção, retração, expurgo e policy; indisponibilidade do cache/grafo não derruba consulta canônica.
- [ ] Sem carga real que justifique ganho, decisão registra “não adotar”, sem implantar serviço especulativo.
