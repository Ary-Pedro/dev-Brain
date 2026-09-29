---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-api-contract-integration-20260929"
id: "cl-research-search-bounds-20260929"
title: "Validar busca combinada local + exploratória e limites"
type: "subtask"
status: "todo"
priority: "high"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["api", "integracao", "contratos", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-api-contract-runtime-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Validar busca combinada local + exploratória e limites

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[02-contrato-api-e-integracao-editorial|P1 — Garantir contrato de API claro e confiável para MegaBrain]]

## Resultado esperado

Com dados reais, verificar `stored_only`, `combined` e `exploratory_only`: consulta local, número máximo de queries, concorrência, limites por domínio, custo/cota e persistência de query/candidatos.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Busca exploratória sempre obedece discovery/domain approval/SSRF e políticas de origem; categoria é filtro/editorial, não whitelist de um site.
- [ ] Candidatos são separados do material já salvo e só seleção explícita pode ser consumida como fonte pela história.
- [ ] Retorno informa query, domínio, data e truncamento; resultados repetidos/dedupe são explicáveis.
