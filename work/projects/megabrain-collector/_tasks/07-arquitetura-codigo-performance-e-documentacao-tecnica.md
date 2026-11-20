---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: cl-architecture-code-performance-20260929
title: P2 — Reauditar arquitetura, código morto e gargalos com evidência atual
type: task
status: blocked
priority: medium
start: ""
due: ""
progress: 75
assignees:
  - "[[pedro cezar]]"
tags:
  - arquitetura
  - performance
  - maintainability
  - backlog-2026-09-29
subtaskIds:
  - "[[07a-atualizar-makesure-e-diagramas-do-codigo|Atualizar Makesure/C4 a partir do código e do runtime atuais]]"
  - "[[07b-auditar-codigo-morto-ciclos-e-rotas-legadas|Auditar ciclos, código morto e rotas legadas atuais]]"
  - "[[07c-medir-workers-e-performance-de-banco|Medir gargalos de workers, filas e banco]]"
  - "[[07d-proteger-benchmark-de-busca|Remover benchmark sintético que gravava no banco]]"
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T13:26:00-03:00
---

# P2 — Reauditar arquitetura, código morto e gargalos com evidência atual

Project: [[megabrain-collector|megabrain-collector]]

## Resultado esperado

Makesure contém snapshots antigos: diagrama C4/fluxos e comparação import cycles/SigNoz não tiveram atualidade verificada. Código está com numerosas alterações locais. Antes de reorganizar, regenerar análise na árvore atual e separar mudança existente, dívida ativa, decisão adiada e hipótese.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Subtasks

- [ ] [[07a-atualizar-makesure-e-diagramas-do-codigo|Atualizar Makesure/C4 a partir do código e do runtime atuais]]
- [ ] [[07b-auditar-codigo-morto-ciclos-e-rotas-legadas|Auditar ciclos, código morto e rotas legadas atuais]]
- [ ] [[07c-medir-workers-e-performance-de-banco|Medir gargalos de workers, filas e banco]]
- [ ] [[07d-proteger-benchmark-de-busca|Impedir benchmark sintético de gravar em banco persistente]]


## Review do grupo — 2026-10-02

07a, 07b e 07d estão `done`. 07c entregou redução comprovada de polling e medição HTTP, mas permanece `blocked` porque runtime não oferece métricas de lease/per-worker e não houve backlog real para medi-las. Parent `blocked`; continuar em outra task, retomar após observabilidade.
