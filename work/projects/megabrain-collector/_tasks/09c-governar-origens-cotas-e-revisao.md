---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[09-seguranca-retencao-e-governanca-de-dados|P1/P2 — Fechar segurança, retenção e governança do acervo]]"
id: cl-source-policy-quotas-20260929
title: Governar origens, quotas e revisão de coleta
type: subtask
status: blocked
priority: medium
start: ""
due: ""
progress: 35
assignees:
  - "[[pedro cezar]]"
tags:
  - security
  - data-governance
  - retention
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[05a-mapear-cobertura-de-origens-e-formatos|Mapear cobertura de fontes, formatos e lacunas]]"
  - "[[05b-validar-policy-discovery-crawl-e-limites|Validar policy de discovery/crawl e limites por origem]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T12:24:00-03:00
---

# Governar origens, quotas e revisão de coleta

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[09-seguranca-retencao-e-governanca-de-dados|P1/P2 — Fechar segurança, retenção e governança do acervo]]

## Resultado esperado

Consolidar registro de origem, política, limites, autorização, quota e decisão humana para jobs, feeds, discovery e crawl. Evitar prometer “todo conteúdo disponível” quando fonte não suporta.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Cada source/domain tem estado/policy/limite e recusa explicável; operação respeita quota.
- [ ] Descoberta, consulta local e crawl seguem autorização e custos separados.
- [ ] Documentação comunica suporte real por origem sem amarrar API à única categoria ou site.


## Auditoria de dependências — 2026-10-02

Bloqueada pela dependência `05b` (policy discovery/crawl), que registra 0 domínios aprovados e exige aprovação específica de um domínio e quota antes de crawl real. Não autoaprovar nem presumir que permissão geral para trabalhar substitui autorização de origem. O mapa de cobertura `05a` está done. Retomar quando existir domínio aprovado ou ajustar a tarefa para só governança documental sem prova de crawl.
