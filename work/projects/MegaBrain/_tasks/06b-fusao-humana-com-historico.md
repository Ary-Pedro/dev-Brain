---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-reconciliation-and-legacy-20260929"
id: "mb-human-merge-preserve-refs-20260929"
title: "Permitir fusão/importação humana com histórico"
type: "subtask"
status: "in-progress"
priority: "medium"
start: ""
due: ""
progress: 10
assignees: ["[[pedro cezar]]"]
tags: ["acervo", "integridade", "legado", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-cross-page-discovery-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-10-02T15:51:00-03:00"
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


## Auditoria de implementação atual — 2026-10-02

- O fluxo importa IDs por duas requisições separadas (attach e select), sem confirmação explícita do impacto; operação idempotente por PK, mas pode ficar parcialmente anexada se a seleção falhar.
- `DELETE /materials/{id}` na verdade desmarca `selected`, não remove vínculo; não existe log histórico de anexar/desmarcar. Texto UI hoje promete “removida da base ativa”, mas não explica que volta como candidata.
- Para cumprir histórico reversível, é necessária migration aditiva e mudança no contrato/API/UI. Não tocar material real sem migration compatível/reversível.
