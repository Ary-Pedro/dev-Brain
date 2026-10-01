---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-security-retention-20260929"
id: "cl-auth-security-audit-20260929"
title: "Auditar auth, escopos, segredos e egress"
type: "subtask"
status: "in-progress"
priority: "high"
start: "2026-09-30T23:45:42-03:00"
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["security", "data-governance", "retention", "backlog-2026-09-29"]
subtaskIds: []
dependencies: []
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-30T23:45:42-03:00"
---

# Auditar auth, escopos, segredos e egress

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[09-seguranca-retencao-e-governanca-de-dados|P1/P2 — Fechar segurança, retenção e governança do acervo]]

## Resultado esperado

Revalidar autenticidade/escopo das API keys, credenciais de fonte, administração, browser worker, rede/SSRF/redirect e logs nos fluxos presentes.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Read/collect/admin são aplicados no servidor em todas as rotas e nenhum segredo aparece em logs/respostas.
- [ ] URL descoberta não vira autorização; resolução DNS/redirect/egress cumpre política atual.
- [ ] Achado crítico fecha antes de release e testes usam alvo autorizado.
