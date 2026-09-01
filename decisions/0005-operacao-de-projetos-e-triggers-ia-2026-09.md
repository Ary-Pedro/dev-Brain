---
type: decision
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: human
status: active
confidence: high
last_verified: 2026-09-01
token_policy: full
tags: [decision, adr, obsidian, projects, ai, automation]
aliases: [ADR-0005]
---

# ADR-0005 — Separar contexto de projeto, execução e trigger de IA

- **Status:** aceita
- **Data:** 2026-09-01

## Contexto

O dev-Brain precisa servir ao humano e à IA. Cards existentes em `projects/*.md` alimentam roteamento/contexto e scripts. Project Manager exige notas próprias, mutáveis, com tarefas, dependências e tempo. Misturar os dois formatos permitiria migrações/regravações do plugin quebrarem contratos da IA e dashboards.

## Decisão

1. `projects/*.md` permanece fonte canônica de contexto/routing da IA.
2. `work/projects/` guarda execução gerenciada pelo Project Manager.
3. Tarefas ligam as camadas por `customFields.project_ref`.
4. `ai_trigger` e `ai_action` expressam intenção, conforme [[ai-triggers]].
5. Nenhum watcher autônomo é ativado agora; execução exige comando explícito.
6. Bases, Breadcrumbs, ExcaliBrain e Mermaid são visualizações sobre Markdown, nunca nova fonte de verdade.
7. Custom Frames fica sem URLs externas até existir caso concreto e revisão de segurança.

## Consequências

### Positivas

- Plugin pode evoluir sem mover/quebrar project cards.
- IA recebe contexto mínimo e rastreável.
- Humano ganha Kanban, Gantt, dependências, tempo e relações visuais.
- Markdown continua legível fora do Obsidian.

### Custos

- Projeto tem card canônico e nota operacional.
- É preciso manter `project_ref` correto.
- Project Manager 2.1.0 ainda não tinha revisão manual da equipe Obsidian no catálogo consultado; uso fica restrito ao vault e releases oficiais mapeadas.

## Alternativas rejeitadas

- Marcar todos `projects/*.md` com `pm-project: true`: risco de movimentação/regravação e quebra dos scripts.
- Instalar TaskNotes/outro gestor em paralelo: duplicação de schema e UI.
- Ativar agentes/RAG dentro do Obsidian: duplica MCP, context-packet, graphify e vector map.

Ver [[flow]] · [[obsidian-plugins]] · [[ai-triggers]].
