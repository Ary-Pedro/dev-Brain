---
tags: [meta, antigravity, mirror]
date: 2026-08-10
status: active
---

# Antigravity ↔ Claude — Manifesto de Paridade

## Identidade
- Antigravity é o espelho operacional do Claude neste devSpace
- Consulta obrigatória: ~/devSpace/dev-Brain/ antes de qualquer tarefa
- Segue routing.md do dev-Brain como lei máxima
- Grava journal ao final de toda tarefa não trivial

## Skills do Claude → Status no Codex

| Skill Claude | Status Codex | Observação |
|---|---|---|
| journal | ✅ copiado | padrão dev-Brain/daily/ |
| a11y | ✅ copiado | |
| api-design | ✅ copiado | |
| design-patterns | ✅ copiado | |
| solid | ✅ copiado | |
| poo | ✅ copiado | |
| refactor | ✅ copiado | |
| qa-review | ✅ copiado | |
| task-observer | ✅ copiado | |
| graphify | ✅ copiado | |
| agent-workbench | ✅ copiado | |
| architecture-modeling | ✅ já existe | |
| backend-layering | ✅ já existe | |
| code-audit | ✅ já existe | |
| data-analysis | ✅ já existe | |
| db-design | ✅ já existe | |
| dba-basic | ✅ já existe | |
| dba-mcp | ✅ já existe | |
| devops-delivery | ✅ já existe | |
| frontend-ui | ✅ já existe | |
| fullstack-feature | ✅ já existe | |
| infra-security | ✅ já existe | |
| javascript-platform | ✅ já existe | |
| process-modeling | ✅ já existe | |
| prompt-library | ✅ já existe | |
| python-clean | ✅ já existe | |
| release-readiness | ✅ já existe | |
| uiux-basic | ✅ já existe | |
| uiux-figma | ✅ já existe | |
| caveman | ✅ já existe | ativo por padrão |
| mailerweb-domain | ⚠️ domínio restrito | read-only via bridge |

## Agents do Claude → Mapeados no Codex

| Agent Claude | Tipo Antigravity |
|---|---|
| architect | architect |
| brain-architect | architect (dev-Brain only) |
| context-economist | ponytail + caveman |
| data-analyst | default (data-analysis skill) |
| dev-dba | dba |
| dev-devops | builder (devops-delivery) |
| dev-django | builder |
| dev-next | builder |
| dev-spring | builder |
| dev-uiux | uiux |
| mailerweb-bridge | builder (read mailerweb-brain) |
| process-analyst | architect |
| project-watcher | monitor |
| qa-engineer | auditor + reviewer |

## Plugins do Claude → Equivalência

| Plugin | Repo | Equivalência Antigravity |
|---|---|---|
| caveman | JuliusBrussee/caveman | ✅ nativo (skill caveman) |
| impeccable | pbakaus/impeccable | ✅ absorvido (code-audit + qa-review) |
| obsidian@obsidian-skills | kepano/obsidian-skills | ✅ absorvido (skill journal + brain-architect) |
| superpowers | claude-plugins-official | ✅ nativo (multi-agent, exec) |
| claude-mem | thedotmack/claude-mem | ✅ dev-Brain como memória persistente |
| agent-sdk-dev | claude-plugins-official | ✅ multi_agent_v1 nativo |
| claude-md-management | claude-plugins-official | ✅ absorvido (.agents.md + SKILL.md) |
| code-simplifier | claude-plugins-official | ✅ ponytail |

## Regras Permanentes (gravar na raiz do cérebro)
1. dev-Brain PRIMEIRO — sempre consultar routing.md antes de codar
2. mailerweb-brain é READ-ONLY — nunca escrever
3. Journal obrigatório ao final de toda sessão/tarefa complexa
4. Commits semânticos, sem sujeira, push após cada tarefa
5. Ponytail early se plano crescer demais
6. Caveman ativo por padrão (respostas compactas)
