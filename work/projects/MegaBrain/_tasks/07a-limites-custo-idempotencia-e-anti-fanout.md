---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-reliability-quality-audit-20260929"
id: "mb-cost-idempotency-20260929"
title: "Limitar custo, duplicação e fan-out de geração"
type: "subtask"
status: "todo"
priority: "high"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["arquitetura", "performance", "confiabilidade", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-provider-cost-qualification-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T12:10:00-03:00"
---

# Limitar custo, duplicação e fan-out de geração

Project: [[MegaBrain|MegaBrain]]
Parent: [[07-confiabilidade-custo-auditoria-e-documentacao|P1/P2 — Controlar custo, velocidade, código morto e documentação]]

## Resultado esperado

Proteger usuários e credenciais caras contra criação/retry em massa. Definir limite por execução, operações idempotentes, confirmação por custo e comandos humanos explícitos.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Chaves idempotentes cobrem agrupamento/research/roteiro/media/render e repetição recupera execução existente.
- [ ] Workflow de alto custo exibe rota, finalidade e teto antes do envio; sem teto confiável, exige autorização individual.
- [ ] Nenhum worker/orquestrador publica nem inicia várias produções por inferência ou botão ambíguo.
