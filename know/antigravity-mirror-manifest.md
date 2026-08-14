---
token_policy: summary-first
type: note
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: ai
source: human
status: active
---
# Antigravity <-> Claude Parity Manifest
Data: 2026-08-10
Mapeamento realizado para espelhar as rotinas do Claude CLI no Antigravity.

## Skills (Conhecimento vs. Ferramenta)
- Absorvidos como prompts base: `a11y`, `api-design`, `architecture-modeling`, `code-audit`, `design-patterns`, `poo`, `solid`, `python-clean`, `frontend-ui`, etc.
- Ferramentas/Processos a implementar: `journal`, `brain-architect`, `dev-brain-sync`.

## Agentes Mapeados
- `architect` -> architect
- `dev-django`, `dev-next`, `dev-spring`, `dev-dba`, `dev-uiux` -> builder / uiux / dba
- `qa-engineer`, `project-watcher` -> auditor / reviewer

## Tarefas Pendentes (To-Do Open Source)
1. Conectar CLI MCP via `std-io` se necessário ferramentas externas de DB e Figma.
2. Fixar `journal` para rodar na parada automática.
