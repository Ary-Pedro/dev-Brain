---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-live-story-flow-20260929"
id: "mb-live-integration-smoke-20260929"
title: "Validar fronteira das APIs em runtime"
type: "subtask"
status: "in-progress"
priority: "high"
start: ""
due: ""
progress: 10
assignees: ["[[pedro cezar]]"]
tags: ["api", "historias", "collector", "e2e", "backlog-2026-09-29"]
subtaskIds: []
dependencies: []
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Validar fronteira das APIs em runtime

Project: [[MegaBrain|MegaBrain]]
Parent: [[02-fluxo-real-collector-ate-sinopse|P1 — Fechar integração real Collector → história e enriquecimento]]

## Resultado esperado

Quando as stacks estiverem operacionais, validar readiness, rede Compose externa, autenticação/escopos e chamadas reais do MegaBrain a categorias, catálogo, busca de candidatos e resolução de materiais.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] MegaBrain e Collector respondem health/readiness e a chamada cruzada passa pelo endpoint público da API, não acesso ao banco/arquivo do outro projeto.
- [ ] São registrados status HTTP, categoria, IDs opacos, query IDs, paginação e estado de truncamento, sem copiar texto-fonte para banco MegaBrain.
- [ ] No levantamento de 29/09 atual, serviços não estavam rodando: não marcar este item concluído por causa do relatório anterior.
