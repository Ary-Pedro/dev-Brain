---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-reliability-quality-audit-20260929"
id: "mb-code-audit-performance-20260929"
title: "Auditar código morto, redundâncias e gargalos com evidência"
type: "subtask"
status: "in-progress"
priority: "medium"
start: "2026-10-02"
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["arquitetura", "performance", "confiabilidade", "backlog-2026-09-29"]
subtaskIds: []
dependencies: []
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-10-02T08:45:01-03:00"
---

# Auditar código morto, redundâncias e gargalos com evidência

Project: [[MegaBrain|MegaBrain]]
Parent: [[07-confiabilidade-custo-auditoria-e-documentacao|P1/P2 — Controlar custo, velocidade, código morto e documentação]]

## Resultado esperado

Rever working tree extensa e comparar rotas 410, componentes antigos, polling, adapters, queries e workers; separar defeito atual de legado intencional antes de propor remoção.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Relatório lista findings por prioridade, arquivo/rota/consulta, evidência de uso ou ausência, impacto e validação.
- [ ] Somente código comprovadamente não usado é proposto para remoção; não executar git clean/reset nem apagar alterações locais.
- [ ] Gargalos são medidos com chamadas/queries/tempo reais e correção sugerida tem critério de melhora.
