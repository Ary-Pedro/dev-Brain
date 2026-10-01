---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-live-story-flow-20260929"
id: "mb-real-group-synopsis-20260929"
title: "Gerar e auditar agrupamento/sinopse com rota autorizada"
type: "subtask"
status: "in-progress"
priority: "high"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["api", "historias", "collector", "e2e", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-live-integration-smoke-20260929", "mb-provider-cost-qualification-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-30T21:26:00-03:00"
---

# Gerar e auditar agrupamento/sinopse com rota autorizada

Project: [[MegaBrain|MegaBrain]]
Parent: [[02-fluxo-real-collector-ate-sinopse|P1 — Fechar integração real Collector → história e enriquecimento]]

## Resultado esperado

Repetir apenas quando houver rota textual utilizável, explícita e com custo/quota compreendidos. A rodada de 29/09 teve cinco respostas 429 e persistiu zero grupos/sinopses; não repetir a chamada enquanto a rota estiver limitada.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Uma chamada real produz grupo e sinopse breve/longa persistidos, com referências rastreáveis a materiais salvos.
- [ ] Pessoa consegue rejeitar/editar o grupo; material redundante ou sem texto integral aparece claramente.
- [ ] Qualidade avaliada pela suficiência narrativa, diversidade/relevância dos blocos e independência/autoria; conexão/preflight isolado não passa.
