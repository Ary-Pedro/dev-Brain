---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-security-retention-20260929"
id: "cl-retention-erasure-20260929"
title: "Definir retenção, expurgo e auditoria de dados"
type: "subtask"
status: "backlog"
priority: "medium"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["security", "data-governance", "retention", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-migration-backup-rollback-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T13:47:00-03:00"
---

# Definir retenção, expurgo e auditoria de dados

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[09-seguranca-retencao-e-governanca-de-dados|P1/P2 — Fechar segurança, retenção e governança do acervo]]

## Resultado esperado

Inventariar text source, documentos/versionamento, claims, logs e artefatos; fechar regra de retenção e executar rotas de erasure/purge só com processo aprovado.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Política documenta o que se guarda, prazo, base/justificativa e efeito em referências downstream.
- [ ] Expurgo irreversível tem confirmação, escopo, trilha auditável e backup/retention compatíveis.
- [ ] Segredos, texto bruto e dados de usuário têm tratamento separado.
- [ ] Política alcança derivados descartáveis (embeddings, cache, Mongo/grafo quando existirem); revogação bloqueia retorno imediatamente e há expurgo verificável.
