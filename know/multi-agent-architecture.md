---
tags: [tech, architecture, agents, tools, knowledge]
type: knowledge
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: ai|human
source: human
status: active
confidence: high
last_verified: 2026-08-15
token_policy: summary-first
---

# Multi-Agent System Architecture

> Documentacao tecnica da arquitetura multi-agentes em construcao: Hermes Agent, OmniRoute, OpenHuman.

## Visao Geral

Sistema composto por 3 camadas que trabalham em conjunto:

```
┌─────────────────────────────────────────────────────────────┐
│                    DESTRIBUTED AGENTS                       │
│  Hermes Agent  │  OpenHuman  │  Claude  │  Codex  │  ...   │
└─────────────────────────────────────────────────────────────┘
                          │
        ┌─────────────────┼─────────────────┐
        │                 │                 │
        ▼                 ▼                 ▼
┌───────────────┐ ┌──────────────┐ ┌─────────────────┐
│   OMNIROUTE   │ │  OPENHUMAN   │ │    TOOLS        │
│               │ │              │ │                 │
│ Model Router  │ │ Memory Tree  │ │ Terminal/Git    │
│ Fallback      │ │ Obsidian     │ │ Browser/Desktop │
│ Quotas/Custo  │ │ Workflows    │ │ MCP Servers     │
└───────────────┘ └──────────────┘ └─────────────────┘
```

## Componentes

### 1. Hermes Agent (Orquestrador)

**Funcao:** Executor principal das tarefas

- Linguagem: Python/Node.js
- Execucao: CLI + Background processes
- Tools: Terminal, File, Code, Browser, Computer Use
- Integracao: MCP, Skills, Cron jobs

**Configuracao:**
```yaml
model:
  provider: custom
  base_url: https://mice-factors-tables-identify.trycloudflare.com/v1
  api_key: sk-7ff...960c
```

### 2. OmniRoute (AI Gateway)

**Funcao:** Roteamento inteligente de modelos

- Endpoint: OpenAI-compatible (`/v1/chat/completions`)
- Features: Fallback, weighted routing, cost optimization
- Modelos suportados: Claude, GPT, Gemini, DeepSeek, etc.

**Rotas por funcao:**
- `agent-main` → Modelo forte para planejamento/codigo
- `agent-fast` → Modelo rapido para tarefas simples
- `agent-review` → Modelo diferente para code review
- `agent-research` → Modelo com contexto longo

### 3. OpenHuman (Interface Visual + Memoria)

**Funcao:** Orquestrador visual com memoria de longo prazo

- Interface: Desktop app com UI rica
- Memoria: SQLite + Vector embeddings
- Workflows: Automacao visual tipo n8n
- Comunicacao: Signal E2E entre agentes

**Recursos visuais:**
- **Brain:** Grafico de memoria e conexoes
- **Workflows:** Fluxos de automacao
- **Connections:** Integracoes (OAuth, MCP)
- **Graph:** Visualizacao de conhecimento

## Arquitetura do Sistema

```
┌─────────────────────────────────────────────────────────────┐
│  1. AGENT PLANE — Hermes                                   │
│     executor / reviewer / researcher                       │
├─────────────────────────────────────────────────────────────┤
│  2. INFERENCE PLANE — OmniRoute                           │
│     models / providers / quotas / custo                    │
├─────────────────────────────────────────────────────────────┤
│  3. KNOWLEDGE PLANE — OpenHuman                           │
│     Memory Tree / Obsidian / historico                    │
├─────────────────────────────────────────────────────────────┤
│  4. EXECUTION PLANE — Tools                                │
│     terminal / git / browser / desktop                     │
├─────────────────────────────────────────────────────────────┤
│  5. LEARNING PLANE — Skills / Traces / Reviews             │
│     memoria reutilizavel / aprendizado incremental         │
└─────────────────────────────────────────────────────────────┘
```

## Fluxo de Tarefa

```
1. Usuario solicita → Hermes recebe
2. Hermes consulta → OpenHuman MCP (memoria)
3. "Ja vimos algo parecido?" → recall de experiencias
4. Hermes planeja → agent-main via OmniRoute
5. Executa → tools (terminal, git, filesystem)
6. Reviewer revisa → agent-review via OmniRoute
7. Aprovado → Skill salva + Nota no OpenHuman
8. Proxima vez → menos tokens, solucao mais rapida
```

## Integracao Tecnica

### Hermes ↔ OmniRoute
```
Hermes → /v1/chat/completions → OmniRoute → Modelo
```

### Hermes ↔ OpenHuman
```
Hermes ←→ MCP (openhuman_mcp.py) ←→ SQLite + Obsidian
```

### OpenHuman ↔ Agentes
```
OpenHuman → Signal E2E → Outros agentes (Claude, Codex, etc)
```

## Memória e Aprendizado

### Tipos de memoria no OpenHuman:
- **Memory Tree:** Grafos de entidades e relacionamentos
- **Obsidian Vault:** Notas em Markdown com wikilinks
- **Sessions:** Historico de conversas
- **Skills:** Procedimentos reaproveitaveis

### Ciclo de aprendizado:
```
Problema → Solucao → Skill/Nota → Recall futuro → Menos tokens
```

## Ferramentas Instaladas

| Ferramenta | Versao | Status | Porta |
|-----------|--------|--------|-------|
| OpenHuman | v0.63.7 | Rodando | 7788 |
| OmniRoute | - | Tunel CF | Cloudflare |
| Hermes | - | Rodando | - |

## Estrutura de Memoria

```
~/.openhuman/
├── users/
│   └── local-desktop-gd2rpln/
│       ├── config.toml
│       ├── workspace/
│       │   ├── memory_tree/      # Grafo de memoria
│       │   ├── flows/            # Workflows
│       │   ├── mcp_clients/      # Servidores MCP
│       │   ├── session_db/       # Bancos de sessao
│       │   └── artifacts/        # Artefatos
│       └── state/                # Estado do sistema
└── memory_tree/
    └── chunks.db                 # SQLite com memorias
```

## Configuracao do OmniRoute

**Tunel Cloudflare:**
```
https://mice-factors-tables-identify.trycloudflare.com/v1
```

**Models disponiveis:**
- coding-quality (padrao)
- agent-main
- agent-fast
- agent-review
- agent-research

## Integracao MCP

**openhuman_mcp.py** fornece 6 ferramentas:
1. `memory.search` — busca textual na memoria
2. `memory.recall` — recall semantico (vetores)
3. `tree.read_chunk` — le um chunk especifico
4. `tree.browse` — navega no grafo
5. `tree.top_entities` — entidades mais referenciadas
6. `tree.list_sources` — fontes de memoria

## Visualizacao

### OpenHuman Dashboard:
- **Brain Graph:** No de memoria, conexoes, confianca
- **Agent Tracker:** Onde cada agente esta atuando
- **Workflow Canvas:** Fluxos de automatizacao visuais
- **Memory Timeline:** Linha do tempo de eventos
- **Signal Chat:** Interface de mensagens entre agentes

## Boas Praticas

1. **Separacao de responsabilidade:**
   - Hermes = o que fazer
   - OmniRoute = qual modelo usar
   - OpenHuman = o que ja sabemos

2. **Economia de tokens:**
   - Usar `agent-fast` para tarefas simples
   - Usar `agent-review` com modelo diferente do main
   - Consultar OpenHuman antes de pesquisar do zero

3. **Aprendizado continuo:**
   - Salvar skills para problemas recorrentes
   - Anotar decisoes no Obsidian
   - Manter memoria tree atualizada

---

**Atualizado:** 2026-08-15
**Status:** Active
**Confianca:** High
