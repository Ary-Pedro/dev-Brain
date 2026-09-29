---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-knowledge-pipeline-20260929"
id: "cl-extractor-status-reconcile-20260929"
title: "Reconciliar estado de extractor, worker e documentação"
type: "subtask"
status: "todo"
priority: "high"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["knowledge", "dados", "extracao", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-current-runtime-baseline-20260929", "cl-migration-backup-rollback-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Reconciliar estado de extractor, worker e documentação

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[03-materializacao-de-conhecimento-auditavel|P1 — Provar pipeline real de documento para conhecimento auditável]]

## Resultado esperado

Inspecionar código/config/runtime para estabelecer qual extractor é instanciado, se outbox é consumida, se LLMExtractor existe apenas como código e quais docs/tarefas são snapshots antigos.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Achado identifica classes/entrypoints ativos, config usada no runtime, fila e persistência observáveis.
- [ ] Bloco B e planejamento deixam de se contradizer sem marcar tarefa histórica como se fosse prova de funcionamento atual.
- [ ] Nenhuma chamada LLM é habilitada nem novo custo é criado durante esta reconciliação.
