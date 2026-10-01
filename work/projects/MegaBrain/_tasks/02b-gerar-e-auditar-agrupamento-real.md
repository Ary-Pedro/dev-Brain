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
progress: 75
assignees: ["[[pedro cezar]]"]
tags: ["api", "historias", "collector", "e2e", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-live-integration-smoke-20260929", "mb-provider-cost-qualification-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-30T21:28:00-03:00"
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

## Execução real — 2026-09-30 21:25

- `POST /story-groups/collect-ideas` pela API real com Cloudflare autorizado: grupo 1 (3 fontes de sereias) e grupo 2 (5 fontes do Pastor e o Lobo), ambos persistidos com sinopses e IDs do Collector. O grupo 2 possui começo, conflito e consequência; grupo 1 falhou no gate editorial por sinopse enciclopédica sem arco dramático.
- Auditoria de cópia em grupo 2 encontrou uma frase de 10+ palavras iguais a uma fonte de fábula. Incluído gate de cópia longa em agrupamento e reescrita; 24 testes de workflow passaram. O grupo existente está sendo reescrito para sanar o legado antes de roteiro.
- A tarefa permanece em andamento porque uma chamada funcional não basta para aprovar qualidade de todo agrupamento.
