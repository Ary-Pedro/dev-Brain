---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-observability-slo-20260929"
id: "cl-operational-diagnostics-20260929"
title: "Fechar alertas e diagnóstico operacional acionável"
type: "subtask"
status: "in-review"
priority: "medium"
start: ""
due: ""
progress: 90
assignees: ["[[pedro cezar]]"]
tags: ["observability", "slo", "operations", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-slo-definition-20260929", "cl-minimal-telemetry-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-10-02T15:10:00-03:00"
---

# Fechar alertas e diagnóstico operacional acionável

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[08-observabilidade-slo-e-diagnostico-operacional|P2 — Definir SLOs e observabilidade mínima útil]]

## Resultado esperado

Expor motivos de falha e fila parada, migração/drift, disponibilidade de fontes e 429/cooldown sem excesso de polling ou payloads sensíveis.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Alerta aponta ação diagnóstica, serviço/rota e severidade.
- [ ] Saúde/readiness não chama serviço saudável quando schema ou integração crítica está indisponível.
- [ ] Relatórios são read-only e não disparam coleta/retry por si mesmos.

## Implementação em revisão — 2026-10-02

- Diagnóstico administrativo read-only agrega schema, filas, códigos de falha sanitizados, 429/cooldown conhecido; não chama origens, migra nem reprocessa.
- Readiness falha fechada quando storage/schema crítico não está disponível. Painel apresenta alertas acessíveis sem inserir texto remoto no DOM.
- Testes: 507 passed, 30 skipped; Ruff nos arquivos alterados passou. Docker real ainda está sendo atualizado e precisa de smoke antes de concluir.
