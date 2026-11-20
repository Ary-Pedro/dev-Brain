---
pm-project: true
id: devbrain-ops-20260901
title: dev-Brain
description: Gestão operacional do vault e do assistente dev. Contexto canônico em [[00-index]] e [[flow]].
color: "#7c6fdd"
icon: 🧠
taskIds:
  - "[[revisar-projetos-ativos|Revisar projetos ativos]]"
  - "[[preparar-próxima-sessão-da-ia|Preparar próxima sessão da IA]]"
  - "[[destilar-conhecimento-da-semana|Destilar conhecimento da semana]]"
  - "[[validar-integração-obsidian-mcp|Validar integração Obsidian MCP]]"
customFields:
  - id: project_ref
    name: Project context
    type: text
    icon: brain
  - id: ai_trigger
    name: AI trigger
    type: select
    options:
      - none
      - ready
      - running
      - blocked
      - done
    icon: bot
  - id: ai_action
    name: AI action
    type: select
    options:
      - analyze
      - plan
      - implement
      - review
      - journal
    icon: workflow
teamMembers:
  - ia
  - "[[pedro cezar]]"
savedViews: []
createdAt: 2026-09-01T13:00:00.000Z
updatedAt: 2026-09-15T15:57:20.107Z
config:
  defaultView: kanban
---

# 🧠 dev-Brain

Gestão operacional do vault e do assistente dev. Contexto canônico em [[00-index]] e [[flow]].

## Tasks
- [ ] [[revisar-projetos-ativos|Revisar projetos ativos]]
- [ ] [[preparar-próxima-sessão-da-ia|Preparar próxima sessão da IA]]
- [ ] [[destilar-conhecimento-da-semana|Destilar conhecimento da semana]]
- [x] [[validar-integração-obsidian-mcp|Validar integração Obsidian MCP]]
