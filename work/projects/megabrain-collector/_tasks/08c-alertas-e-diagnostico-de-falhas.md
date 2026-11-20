---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[08-observabilidade-slo-e-diagnostico-operacional|P2 — Definir SLOs e observabilidade mínima útil]]"
id: cl-operational-diagnostics-20260929
title: Fechar alertas e diagnóstico operacional acionável
type: subtask
status: done
priority: medium
start: ""
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - observability
  - slo
  - operations
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[08a-definir-slo-por-rota-e-fila|Definir SLO por API, worker e fila]]"
  - "[[08b-escolher-telemetria-minima|Escolher telemetria mínima e decidir OTel/SigNoz]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T15:19:00-03:00
---

# Fechar alertas e diagnóstico operacional acionável

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[08-observabilidade-slo-e-diagnostico-operacional|P2 — Definir SLOs e observabilidade mínima útil]]

## Resultado esperado

Expor motivos de falha e fila parada, migração/drift, disponibilidade de fontes e 429/cooldown sem excesso de polling ou payloads sensíveis.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Alerta aponta ação diagnóstica, serviço/rota e severidade.
- [x] Saúde/readiness falha fechada sem storage/schema crítico; não depende de probe externo.
- [x] Relatórios são read-only e não disparam coleta/retry por si mesmos.

## Implementação em revisão — 2026-10-02

- Diagnóstico administrativo read-only agrega schema, filas, códigos de falha sanitizados, 429/cooldown conhecido; não chama origens, migra nem reprocessa.
- Readiness falha fechada quando storage/schema crítico não está disponível. Painel apresenta alertas acessíveis sem inserir texto remoto no DOM.
- Testes: 507 passed, 30 skipped; Ruff nos arquivos alterados passou. Docker real atualizado; smoke autenticado: readiness 200, diagnóstico 200, sem auth 401, schema ready, read_only=true, network_probes=0; fila elegível e outbox pendente zerados. Alerta source_unavailable representa apenas falha previamente observada, sem probe atual.

- Revisão final: `507 passed, 30 skipped`; Ruff nos arquivos alterados passou; commit `743a611`; sem push.
