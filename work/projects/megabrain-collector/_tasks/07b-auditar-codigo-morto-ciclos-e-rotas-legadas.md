---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-architecture-code-performance-20260929"
id: "cl-dead-code-cycle-audit-20260929"
title: "Auditar ciclos, código morto e rotas legadas atuais"
type: "subtask"
status: "backlog"
priority: "medium"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["arquitetura", "performance", "maintainability", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-refresh-makesure-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Auditar ciclos, código morto e rotas legadas atuais

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[07-arquitetura-codigo-performance-e-documentacao-tecnica|P2 — Reauditar arquitetura, código morto e gargalos com evidência atual]]

## Resultado esperado

Revalidar ciclo adapters/web/extractor/gateway, endpoints, módulos e componentes citados pelos relatórios antigos. Não assumir que localização de classe ou arquivo prova execução/uso.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Achados apontam import/call sites, rota acessível, consumo e risco.
- [ ] Remoção só é proposta após teste de consumidor e inventário de uso; endpoints compatíveis não são removidos sem plano.
- [ ] Working tree não é limpa/resetada nem arquivos pré-alterados sobrescritos.
