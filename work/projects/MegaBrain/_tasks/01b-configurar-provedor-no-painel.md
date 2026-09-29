---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-provider-catalog-20260929"
id: "mb-provider-setup-ux-20260929"
title: "Simplificar configuração de provedor no painel"
type: "subtask"
status: "in_progress"
priority: "high"
start: "2026-09-29"
due: ""
progress: 5
assignees: ["[[pedro cezar]]"]
tags: ["provedores", "ux", "integracao", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["mb-provider-inventory-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T19:10:00-03:00"
---

# Simplificar configuração de provedor no painel

Project: [[MegaBrain|MegaBrain]]
Parent: [[01-catalogo-provedores-e-configuracao|P1 — Catálogo e configuração clara de provedores por modalidade]]

## Resultado esperado

Reorganizar UX de setup para explicar como obter e inserir API key, selecionar endpoint/modelo e testar credenciais sem misturar custos, modalidades ou serviços não ativos.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Formulário mostra modalidade, modelo, endpoint/base URL quando aplicável e origem segura da credencial.
- [ ] Ajuda distingue teste de conexão, chamada de geração e teste de qualidade; estados e erros orientam próximo passo.
- [ ] Nenhuma chave é exibida em claro após salvar; teste não dispara conteúdo nem custo inesperado.
