---
pm-task: true
projectId: "344gtwckmtvrno5c"
parentId: "mb-provider-catalog-20260929"
id: "mb-provider-inventory-20260929"
title: "Inventariar provedores e capacidades por modalidade"
type: "subtask"
status: "in_progress"
priority: "high"
start: "2026-09-29"
due: ""
progress: 10
assignees: ["[[pedro cezar]]"]
tags: ["provedores", "ux", "integracao", "backlog-2026-09-29"]
subtaskIds: []
dependencies: []
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T19:05:00-03:00"
---

# Inventariar provedores e capacidades por modalidade

Project: [[MegaBrain|MegaBrain]]
Parent: [[01-catalogo-provedores-e-configuracao|P1 — Catálogo e configuração clara de provedores por modalidade]]

## Resultado esperado

Levantar as rotas realmente implementadas e os provedores principais que podem ser configurados para texto, imagem, áudio e vídeo. Diferenciar produto/serviço externo, adapter de protocolo e rota ativa; identificar Pollinations WAN (vídeo) como preço desconhecido/não chamada até validação.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Inventário baseado em código e documentação oficial do provedor, não em suposição; inclui data e URL da informação de preço/quota.
- [ ] Cada item é marcado por modalidade e operação concreta (LLM JSON, imagem, TTS, vídeo, composer local).
- [ ] OmniRoute não é listado como integração ativa; compatibilidade genérica OpenAI-compatible só aparece como capability quando o adapter existir.
