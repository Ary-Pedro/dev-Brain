---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: cl-runtime-data-release-20260929
title: P1 — Restabelecer evidência de runtime, dados e release
type: task
status: blocked
priority: high
start: 2026-09-30
due: ""
progress: 65
assignees:
  - "[[pedro cezar]]"
tags:
  - runtime
  - dba
  - release
  - backlog-2026-09-29
subtaskIds:
  - "[[01a-levantar-runtime-e-banco-atuais|Levantar runtime e banco reais em modo seguro]]"
  - "[[01b-aplicar-migrations-e-ensaiar-rollback|Aplicar migrations aditivas e ensaiar backup/restore/rollback]]"
  - "[[01c-readiness-e-smoke-cruzado|Validar readiness cruzada Collector ↔ MegaBrain]]"
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T04:03:01-03:00
---

# P1 — Restabelecer evidência de runtime, dados e release



## Resultado esperado

Relatórios de 29/09 descrevem um estado anterior. No levantamento atual a API/UI não respondeu em 8010/8020/3005 e os serviços de MegaBrain/Collector não foram encontrados ativos. Não acessar banco por fora nem declarar qualidade/dados atuais sem subir stack e usar contratos; execução anterior e contagens antigas são snapshots.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

Project: [[megabrain-collector|megabrain-collector]]

## Subtasks
- [x] [[01a-levantar-runtime-e-banco-atuais|Levantar runtime e banco reais em modo seguro]]
- [ ] [[01b-aplicar-migrations-e-ensaiar-rollback|Aplicar migrations aditivas e ensaiar backup/restore/rollback]]
- [x] [[01c-readiness-e-smoke-cruzado|Validar readiness cruzada Collector ↔ MegaBrain]]

## Gate P1 atualizado — 2026-10-02 04:03 -03:00

- 01a/01c readiness concluídos; 01b permanece `blocked` porque o banco real não tem observações/eventos/claims multiversão suficientes para provar requisito temporal sem fabricar facts. Backup e restore físico/lógico ensaiados; release segue NO-GO. Parent bloqueado até dados reais; seguir outras tarefas independentes.


## Auditoria cruzada de bloqueio — 2026-10-02

- A justificativa inicial (API/UI indisponíveis) ficou obsoleta. Runtime real agora respondeu: MegaBrain `/health` 200, Collector `/health/ready` 200, Studio `/historias` 200; containers API/Studio/Collector/PostgreSQL ativos. Não manter ausência de runtime como blocker.
- `01a` e `01c` estão concluídas; checklist do pai agora reflete isso. `01b` continua `blocked` pelo impeditivo atual: não há evidência factual temporal suficiente (Observation/Event/Assessment e versões comparáveis) para validar o requisito sem inventar dados.
- Parent permanece `blocked` por dados/release, não por serviço parado. Nenhuma escrita, migração ou geração foi realizada nesta auditoria.
