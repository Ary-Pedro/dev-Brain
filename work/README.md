---
type: note
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: human
status: active
last_verified: 2026-09-01
token_policy: summary-first
tags: [operations, projects, ai]
---

# work — execução operacional

Arquivos gerenciados pelo Project Manager. Fonte operacional para tarefas, prazos, dependências e tempo.

- Contexto estável da IA: `projects/*.md`.
- Execução mutável: `work/projects/`.
- Pessoas: `work/people/`.
- Automação: só executar tarefa quando `customFields.ai_trigger: ready` **e** houver comando explícito do usuário/agente.

Não mover `projects/*.md` para esta pasta.
