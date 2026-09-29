---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-knowledge-pipeline-20260929"
id: "cl-relation-semantics-20260929"
title: "Decidir semântica de atualização temporal de claims"
type: "subtask"
status: "backlog"
priority: "medium"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["knowledge", "dados", "extracao", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-real-knowledge-batch-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T13:47:00-03:00"
---

# Decidir semântica de atualização temporal de claims

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[03-materializacao-de-conhecimento-auditavel|P1 — Provar pipeline real de documento para conhecimento auditável]]

## Resultado esperado

Validar com dados reais o vocabulário completo (`supports`, `challenges`, `updates`, `corrects`, `supersedes`, `not_comparable`, `part_of`, `caused_by`), justificativa e compatibilidade de tipo. Fechar timeline por tempo observado/publicado sem apagar incerteza ou conflito; manter variantes de produto, moeda/unidade/condição/loja-vendedor/`observed_at` separadas. Não inferir relação apenas por similaridade.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Exemplos reais demonstram tipos compatíveis/incompatíveis, previsão inicial→atualização e conflito preservado na timeline.
- [ ] Não se criam relações com nome, embedding ou proximidade isolados; cada aresta tem justificativa auditável.
- [ ] Valores comparáveis preservam unidade, variante, condição, loja/vendedor e instante observado.
- [ ] Mudança de schema, se necessária, tem migration aditiva, rollback e compatibilidade provados.
