---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: cl-security-retention-20260929
title: P1/P2 — Fechar segurança, retenção e governança do acervo
type: task
status: blocked
priority: high
start: ""
due: ""
progress: 30
assignees:
  - "[[pedro cezar]]"
tags:
  - security
  - data-governance
  - retention
  - backlog-2026-09-29
subtaskIds:
  - "[[09a-auditar-auth-escopos-segredos-e-egress|Auditar auth, escopos, segredos e egress]]"
  - "[[09b-definir-retencao-expurgo-e-auditoria|Definir retenção, expurgo e auditoria de dados]]"
  - "[[09c-governar-origens-cotas-e-revisao|Governar origens, quotas e revisão de coleta]]"
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T12:25:00-03:00
---

# P1/P2 — Fechar segurança, retenção e governança do acervo

Project: [[megabrain-collector|megabrain-collector]]

## Resultado esperado

Preservar coleta autorizada e limites de acesso, proteger chaves e dados, controlar retenção/purge e auditar decisões. A API trabalha com várias origens, mas não oferece bypass de paywall/login nem rastreamento irrestrito.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Subtasks

- [ ] [[09a-auditar-auth-escopos-segredos-e-egress|Auditar auth, escopos, segredos e egress]]
- [ ] [[09b-definir-retencao-expurgo-e-auditoria|Definir retenção, expurgo e auditoria de dados]]
- [ ] [[09c-governar-origens-cotas-e-revisao|Governar origens, quotas e revisão de coleta]]


## Review de grupo — 2026-10-02

09a `done`; 09b `blocked` pela dependência de rollback FK-safe e amostra factual real; 09c `blocked` pela policy que exige domínio/quota aprovados antes de crawl. Parent `blocked`; sem bypass de autorização ou purge destrutivo. Seguir tarefa independente.
