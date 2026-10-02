---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-optional-projections-p9-20260929"
id: "cl-projection-go-no-go-20260929"
title: "Registrar decisão go/no-go, adoção ou adiamento"
type: "subtask"
status: "blocked"
priority: "medium"
start: ""
due: ""
progress: 20
assignees: ["[[pedro cezar]]"]
tags: ["architecture", "adr", "release", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-vector-real-benchmark-20260929", "cl-graph-cache-measurement-20260929", "cl-migration-backup-rollback-20260929"]
createdAt: "2026-09-29T13:47:00-03:00"
updatedAt: "2026-10-02T15:27:00-03:00"
---

# Registrar decisão go/no-go, adoção ou adiamento

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[10-projecoes-vetoriais-grafo-cache|P9 — Prototipar projeções opcionais sem tocar a fonte da verdade]]

## Critérios de aceite

- [ ] ADR informa problema real, alternativa sem tecnologia nova, corpus/queries, resultado/limitações, custo/licença/privacidade, operação, backup/retention e rollback.
- [ ] Adoção escolhe no máximo um índice vetorial principal; migração é aditiva, rebuild/expurgo/fallback testados e ownership operacional nomeado.
- [ ] Se limiar de ganho não for atingido, backend fica fora e plano registra critério para reabrir sem transformar ausência em pendência de produção.

## Gate e bloqueio — 2026-10-02

- Não há benchmark real autorizado nem corpus humano rotulado; critérios quantitativos de adoção não podem ser preenchidos sem inventar resultado. `10b` bloqueada por dependências `01b`/`03b`.
- Decisão provisória permitida pela arquitetura: manter FTS/PostgreSQL, nenhum serviço vetorial/grafo/cache em produção. ADR final continua bloqueado até satisfazer os critérios de `10b`; não há implementação pendente para produção.
