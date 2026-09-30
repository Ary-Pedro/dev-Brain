---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-provider-catalog-20260929"
id: "mb-provider-cost-qualification-20260929"
title: "Exibir custo, cotas e qualificação real das rotas"
type: "subtask"
status: "in_progress"
priority: "high"
start: "2026-09-30"
due: ""
progress: 10
assignees: ["[[pedro cezar]]"]
tags: ["provedores", "ux", "integracao", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-provider-inventory-20260929", "mb-provider-setup-ux-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-30T"
---

# Exibir custo, cotas e qualificação real das rotas

Project: [[MegaBrain|MegaBrain]]
Parent: [[01-catalogo-provedores-e-configuracao|P1 — Catálogo e configuração clara de provedores por modalidade]]

## Resultado esperado

Manter informação comercial por rota, não rótulos globais de gratuito/pago. Resolver informações desconhecidas antes de uso que possa custar dinheiro.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Preço, cota, crédito de teste e limites variáveis são dados separados, com fonte e última verificação.
- [ ] Rota com preço desconhecido não é chamada até consentimento explícito, por operação.
- [ ] Teste real registra provedor/modelo, resultado, custo quando obtível e artefato produzido sem vazar segredos.
