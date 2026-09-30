---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: ""
id: "cl-runtime-data-release-20260929"
title: "P1 — Restabelecer evidência de runtime, dados e release"
type: "task"
status: "in-progress"
priority: "high"
start: "2026-09-30"
due: ""
progress: 10
assignees: ["[[pedro cezar]]"]
tags: ["runtime", "dba", "release", "backlog-2026-09-29"]
subtaskIds: ["cl-current-runtime-baseline-20260929", "cl-migration-backup-rollback-20260929", "cl-cross-service-readiness-20260929"]
dependencies: []
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-30T12:07:00-03:00"
---

# P1 — Restabelecer evidência de runtime, dados e release

Project: [[megabrain-collector|megabrain-collector]]

## Resultado esperado

Relatórios de 29/09 descrevem um estado anterior. No levantamento atual a API/UI não respondeu em 8010/8020/3005 e os serviços de MegaBrain/Collector não foram encontrados ativos. Não acessar banco por fora nem declarar qualidade/dados atuais sem subir stack e usar contratos; execução anterior e contagens antigas são snapshots.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Subtasks

- [ ] [[01a-levantar-runtime-e-banco-atuais|Levantar runtime e banco reais em modo seguro]]
- [ ] [[01b-aplicar-migrations-e-ensaiar-rollback|Aplicar migrations aditivas e ensaiar backup/restore/rollback]]
- [ ] [[01c-readiness-e-smoke-cruzado|Validar readiness cruzada Collector ↔ MegaBrain]]
