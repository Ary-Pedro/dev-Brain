---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-architecture-code-performance-20260929"
id: "cl-refresh-makesure-20260929"
title: "Atualizar Makesure/C4 a partir do código e do runtime atuais"
type: "subtask"
status: "in-progress"
priority: "medium"
start: "2026-10-01"
due: ""
progress: 10
assignees: ["[[pedro cezar]]"]
tags: ["arquitetura", "performance", "maintainability", "backlog-2026-09-29"]
subtaskIds: []
dependencies: []
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Atualizar Makesure/C4 a partir do código e do runtime atuais

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[07-arquitetura-codigo-performance-e-documentacao-tecnica|P2 — Reauditar arquitetura, código morto e gargalos com evidência atual]]

## Resultado esperado

Regenerar callgraph, fluxos, import graph e C4 após conferir comandos e árvore real; comparar com desenho ideal e runtime. SVGs existentes não têm freshness provada.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Relatório registra commit/dirty working tree, arquivos de origem, hora de geração e comandos.
- [ ] Dois fluxos de entrada e convergência journal/outbox são mostrados corretamente.
- [ ] Snapshots antigos são marcados históricos ou substituídos sem perda de evidência.
