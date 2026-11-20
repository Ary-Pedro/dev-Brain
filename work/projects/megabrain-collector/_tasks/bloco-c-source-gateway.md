---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: collector-source-gateway-20260924
title: Bloco C — SourceGateway (HN/Wikipedia como implementações do contrato)
type: task
status: done
priority: medium
start: 2026-09-24
due: ""
progress: 100
assignees: []
tags:
  - arquitetura
  - gateway
  - refactor
subtaskIds: []
dependencies:
  - "[[bloco-b-pipeline-coleta-para-conhecimento|Bloco B — pipeline automático documento → claim/evidência]]"
createdAt: 2026-09-24T14:50:00-03:00
updatedAt: 2026-09-24T14:55:00-03:00
completed: 2026-09-24
---

Project: [[megabrain-collector|megabrain-collector]]

`PLANEJAMENTO.md` §31/§5: remover o viés de plataforma do `if source==` fixo em `collector/adapters.py`, tornando HN/Wikipedia implementações de um contrato `SourceGateway`, não a própria arquitetura.

## Escopo
- [x] Interface `SourceGateway` (`validate_configuration`/`capabilities`/`authenticate`/`discover`/`fetch`/`refresh_credentials`/`healthcheck`).
- [x] `HackerNewsGateway` migrado.
- [x] `WikipediaGateway` migrado.
- [x] `adapters.collect()` delega ao registro `GATEWAYS`, sem quebrar comportamento externo.

## Fora de escopo nesta rodada
Migrar RSS/web para o contrato pleno de Gateway — o próprio §31 permite migração incremental ("não é obrigatório refatorar tudo de uma vez"); ambos já são módulos isolados hoje, migração fica para quando um Gateway concreto precisar das capacidades declaradas (paginação/cursor/quota/browser_required).

## Entrega (24/09)
- `collector/gateway.py`: `Protocol SourceGateway` + `HackerNewsGateway`/`WikipediaGateway` + registro `GATEWAYS`.
- `collector/adapters.py::collect()`: delega ao registro em vez de `if/elif`.
- Testes: `tests/test_gateway.py` (6 casos). Suite completa: 348 passed, 25 skipped, mesma falha pré-existente não relacionada.
