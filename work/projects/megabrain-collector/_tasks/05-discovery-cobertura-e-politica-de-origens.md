---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: cl-discovery-coverage-20260929
title: P2 — Ampliar cobertura com descoberta genérica e governada
type: task
status: blocked
priority: medium
start: ""
due: ""
progress: 65
assignees:
  - "[[pedro cezar]]"
tags:
  - discovery
  - sources
  - governance
  - backlog-2026-09-29
subtaskIds:
  - "[[05a-mapear-cobertura-de-origens-e-formatos|Mapear cobertura de fontes, formatos e lacunas]]"
  - "[[05b-validar-policy-discovery-crawl-e-limites|Validar policy de discovery/crawl e limites por origem]]"
  - "[[05c-pesquisa-variada-e-diversidade|Avaliar diversidade e eficácia das pesquisas exploratórias]]"
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T15:29:00-03:00
---

# P2 — Ampliar cobertura com descoberta genérica e governada

Project: [[megabrain-collector|megabrain-collector]]

## Resultado esperado

Collector é ferramenta viva para pesquisar conteúdos de várias origens; API não deve ser presa a uma única categoria/site nem prometer acesso universal. Manter fontes, políticas, limites e conteúdo independente do MegaBrain.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Subtasks

- [ ] [[05a-mapear-cobertura-de-origens-e-formatos|Mapear cobertura de fontes, formatos e lacunas]]
- [ ] [[05b-validar-policy-discovery-crawl-e-limites|Validar policy de discovery/crawl e limites por origem]] — bloqueado: exige aprovação explícita de um domínio e quota pelo proprietário.
- [ ] [[05c-pesquisa-variada-e-diversidade|Avaliar diversidade e eficácia das pesquisas exploratórias]]


## Estado alinhado — 2026-10-02

- 05a e 05c concluídas; 05b continua bloqueada porque o Collector tem zero domínios aprovados e a policy não permite autoaprovação. Sem domínio explicitamente aprovado, não rodar crawl real.
