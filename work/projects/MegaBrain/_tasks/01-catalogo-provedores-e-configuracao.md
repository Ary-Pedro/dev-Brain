---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: ""
id: "mb-provider-catalog-20260929"
title: "P1 — Catálogo e configuração clara de provedores por modalidade"
type: "task"
status: "in_progress"
priority: "high"
start: "2026-09-29"
due: ""
progress: 33
assignees: ["[[pedro cezar]]"]
tags: ["provedores", "ux", "integracao", "backlog-2026-09-29"]
subtaskIds: ["mb-provider-inventory-20260929", "mb-provider-setup-ux-20260929", "mb-provider-cost-qualification-20260929"]
dependencies: []
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T19:10:00-03:00"
---

# P1 — Catálogo e configuração clara de provedores por modalidade

Project: [[MegaBrain|MegaBrain]]

## Resultado esperado

Tornar configuração de IA compreensível e honesta. Organizar provedores por função (texto, imagem, áudio, vídeo), em vez de separar “grátis/pago”. Registrar capacidade, preço/cota e estado por rota, com instrução para o usuário configurar as próprias credenciais. OmniRoute foi apenas referência de UX; não deve aparecer como serviço ofertado nem ser configurado. Adapter OpenAI-compatible genérico só entra se houver suporte real e configuração explícita.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Subtasks

- [ ] [[01a-inventariar-provedores-por-modalidade|Inventariar provedores e capacidades por modalidade]]
- [ ] [[01b-configurar-provedor-no-painel|Simplificar configuração de provedor no painel]]
- [ ] [[01c-custo-cotas-e-qualificacao-de-rotas|Exibir custo, cotas e qualificação real das rotas]]
