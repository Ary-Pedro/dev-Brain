---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: 
id: "mb-prevent-blockers-20261002"
title: "P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)"
type: "task"
status: "todo"
priority: "high"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["prevencao", "processo", "backlog-2026-10-02"]
subtaskIds: ["mb-prev-provider-qualification-20261002", "mb-prev-stale-synopsis-20261002", "mb-prev-content-modes-runtime-20261002", "mb-prev-approved-script-flow-20261002", "mb-prev-studio-reflects-backend-20261002", "mb-prev-release-smoke-20261002"]
dependencies: []
createdAt: "2026-10-02T09:10:00-03:00"
updatedAt: "2026-10-02T09:10:00-03:00"
---

# P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)

Project: [[MegaBrain|MegaBrain]]

## Resultado esperado
Cada impedimento do MegaBrain tem causa raiz tratada e controle contra repetição. Os cards bloqueados voltam ao fluxo quando o subcard correspondente fecha.

## Mapa impedimento → subcard
| Impedimento | Cards | Subcard |
|---|---|---|
| 429, custo e cota não confirmados | 01c, 03c, 04c | [[11a-provedor-sem-429-custo-e-cota-qualificados]] |
| Sinopse obsoleta (reabertos pela auditoria) | 02b, 02c, P1 integração | [[11b-sinopse-obsoleta-e-ressintese-controlada]] |
| Modos só em especificação | 05a, 05d | [[11c-modos-de-conteudo-no-runtime]] |
| Sem roteiro real aprovado | 03c, 04c | [[11d-roteiro-real-aprovado-com-fila-de-revisao]] |
| Studio não reflete o backend | 05d, 07a/07b | [[11e-studio-reflete-as-regras-do-backend]] |
| Runtime sem migration/restart | 07b | [[11f-migration-restart-e-smoke-de-release]] |

Dependência cruzada: a produção de conhecimento real do Collector (card 11a de lá) e o gate de revisão (11h de lá) valem para os dois projetos.

## Critérios de aceite
- [ ] Os 6 subcards `done` com revisão independente.
- [ ] Nenhum card `blocked` sem `bloqueado-por` e próximo passo executável.
