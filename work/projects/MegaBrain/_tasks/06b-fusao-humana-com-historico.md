---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-reconciliation-and-legacy-20260929"
id: "mb-human-merge-preserve-refs-20260929"
title: "Permitir fusão/importação humana com histórico"
type: "subtask"
status: "backlog"
priority: "medium"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["acervo", "integridade", "legado", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-cross-page-discovery-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Permitir fusão/importação humana com histórico

Project: [[MegaBrain|MegaBrain]]
Parent: [[06-reconciliacao-global-e-renders-legados|P2 — Reconciliar histórias paginadas e proteger artefatos legados]]

## Resultado esperado

Importar referências de um grupo a outro, deduplicar apenas IDs idênticos e preservar versões/seleções/referências.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Operação exige confirmação e mostra impacto antes de salvar.
- [ ] Histórico registra material adicionado/removido e permite corrigir operação sem apagar história fonte.
- [ ] Uma mesma fonte usada em sucessivas lacunas não gera relação artificial 1:1 com vídeo.
