---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-script-quality-20260929"
id: "mb-approved-real-script-20260929"
title: "Concluir uma história real até roteiro aprovado"
type: "subtask"
status: "todo"
priority: "high"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["roteiro", "qualidade", "workflow", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-gap-search-rewrite-20260929", "mb-script-quality-review-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Concluir uma história real até roteiro aprovado

Project: [[MegaBrain|MegaBrain]]
Parent: [[03-roteiro-completo-e-qualidade-editorial|P1 — Garantir roteiro completo, campo a campo, com aprovação humana]]

## Resultado esperado

Após corrigir disponibilidade/configuração do provider e integrar Collector, percorrer fluxo real com material salvo ou autoria manual explicitamente escolhida. Avaliar roteiro final sem exigir que usuário leia blocos internos.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Existe história real, completa e aprovada pela pessoa; cenário/estilo/categoria são coerentes.
- [ ] Evidência distingue Collector utilizado, fontes selecionadas, resposta de IA, gravação, revisão e aprovação humana.
- [ ] Sem fallback/mock, sem usar texto de fonte como conteúdo final e sem marcar aprovado quando provider rejeita.
