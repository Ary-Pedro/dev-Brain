---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[06-reconciliacao-global-e-renders-legados|P2 — Reconciliar histórias paginadas e proteger artefatos legados]]"
id: mb-cross-page-discovery-20260929
title: Localizar possíveis histórias repetidas entre páginas
type: subtask
status: done
priority: medium
start: ""
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - acervo
  - integridade
  - legado
  - backlog-2026-09-29
subtaskIds: []
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T15:46:00-03:00
---

# Localizar possíveis histórias repetidas entre páginas

Project: [[MegaBrain|MegaBrain]]
Parent: [[06-reconciliacao-global-e-renders-legados|P2 — Reconciliar histórias paginadas e proteger artefatos legados]]

## Resultado esperado

Desenhar comparação incremental entre páginas/lotes e correspondência candidata, mantendo a regra de não fazer fusão fuzzy automática.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Todos os cursores/lotes relevantes podem ser comparados sem truncar o estado.
- [x] Candidato mostra razão da correspondência e mantém histórias separadas até decisão humana.
- [x] Testes com duas histórias parecidas e duas histórias idênticas provam que similaridade não aciona merge.


## Implementação iniciada — 2026-10-02

- Runtime real tem 2 histórias salvas, mas API/painel só listavam `limit=100` sem next page. Vou tornar a navegação completa e oferecer apenas candidatos com motivo; sem fusão automática.

## Implementação/revisão — 2026-10-02

- `/historias` agora pagina histórias salvas de 100 em 100 até o fim, aponta candidatos por título/sinopse e explica o motivo. Sugestões são somente para revisão; nenhuma fonte compartilhada, semelhança ou igualdade mescla histórias.
- Testes unitários: 4 passaram (história similar, título idêntico normalizado, sinopse longa e fonte compartilhada isolada). TypeScript passou. Build real do Studio completou.
- Smoke no Chrome contra MegaBrain/Collector locais reais: 2 histórias visíveis, paginação concluída, zero erro de página; nenhuma gravação/criação de dado. Commit `cfb0e00`, sem push.
