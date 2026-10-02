---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-reconciliation-and-legacy-20260929"
id: "mb-legacy-render-audit-20260929"
title: "Auditar renders legados antes de validação ou publicação"
type: "subtask"
status: "in-progress"
priority: "medium"
start: ""
due: ""
progress: 10
assignees: ["[[pedro cezar]]"]
tags: ["acervo", "integridade", "legado", "backlog-2026-09-29"]
subtaskIds: []
dependencies: []
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-10-02T06:45:30-03:00"
---

# Auditar renders legados antes de validação ou publicação

Project: [[MegaBrain|MegaBrain]]
Parent: [[06-reconciliacao-global-e-renders-legados|P2 — Reconciliar histórias paginadas e proteger artefatos legados]]

## Resultado esperado

Inspecionar todos os renders legados relevantes, não só metadados; classificar origem, marcações/fonte queimadas, qualidade e validade do status.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Cada artefato auditado tem ffprobe, inspeção de quadros e revisão de áudio/conteúdo.
- [ ] Artefatos com crédito/fonte incorporados, sem proveniência ou sem revisão ficam claramente pendentes/arquivados.
- [ ] Nada é apagado/publicado automaticamente; registrar decisão de manter, corrigir ou retirar.


## Execução iniciada — 2026-10-02

- Vou identificar os renders persistidos no banco/volumes reais, inventariar origem e estado, então inspecionar arquivo com `ffprobe`, quadros e áudio. Sem publicar ou apagar artefato.
