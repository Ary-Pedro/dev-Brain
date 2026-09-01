---
pm-project: true
id: devbrain-ops-20260901
title: dev-Brain
description: Gestão operacional do vault e do assistente dev. Contexto canônico em [[00-index]] e [[flow]].
color: "#7c6fdd"
icon: 🧠
taskIds:
  - db-review-projects
  - db-prepare-ai-session
  - db-review-knowledge
  - db-validate-mcp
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
teamMembers: []
savedViews: []
createdAt: 2026-09-01T13:00:00.000Z
updatedAt: 2026-09-01T13:00:00.000Z
config:
  defaultView: kanban
---

# 🧠 dev-Brain

Gestão operacional do vault e do assistente dev. Contexto canônico em [[00-index]] e [[flow]].

## Tasks
- [ ] [[revisar-projetos-ativos\|Revisar projetos ativos]]
- [ ] [[preparar-proxima-sessao-da-ia\|Preparar próxima sessão da IA]]
- [ ] [[destilar-conhecimento-da-semana\|Destilar conhecimento da semana]]
- [x] [[validar-integracao-obsidian-mcp\|Validar integração Obsidian MCP]]
