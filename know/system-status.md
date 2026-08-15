---
tags: [status, architecture, systems]
type: status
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

# Status do Sistema Multi-Agentes

> Resumo do estado atual dos sistemas em produção.

## Visão Geral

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
│ Fallback      │ │ Graph        │ │ Browser/Desktop │
│ Quotas/Custo  │ │ Sources      │ │ MCP Servers     │
└───────────────┘ └──────────────┘ └─────────────────┘
```

## Componentes

### 1. dev-Brain (Referência)
**Status:** ✅ Versionado localmente  
**Path:** `~/dev-Brain`  
**Commits:** 5 (último: 7982443)  
**Conhecimento:** 26 docs em `know/` (415KB)  
**Propósito:** Modelo de estrutura de conhecimento técnico

**Docs principais:**
- `multi-agent-architecture.md` - Arquitetura Hermes+OmniRoute+OpenHuman
- `engineering-fundamentals.md` - SOLID, Big O, Design Patterns
- `frontend-patterns.md` - UI/UX patterns
- `database-design.md` - SQL/NoSQL design
- `opensource-tools.md` - Catálogo de ferramentas

**Git:**
- Origin: `git@github.com:Ary-Pedro/dev-Brain.git`
- Status: Local apenas (sem push - autenticação pendente)
- Branch: main

### 2. OpenHuman (Gerenciador de Memória)
**Status:** ✅ Rodando  
**Versão:** v0.63.7  
**API:** http://127.0.0.1:7788  
**Processos:** 7 instances  
**Memória:** 1 node criado  
**Vault:** `~/.openhuman/vault/` (1 arquivo)

**Fontes configuradas:**
- OpenHuman Vault (Local Folder)
- Claude Code sessions (2 sessions, 9 turns)
- Codex sessions (1 session, 2 turns)

**Interface:**
- Brain (memória)
- Graph (grafo visual)
- Sources (fontes de dados)
- Workflows (automações)
- Chat

### 3. OmniRoute (Model Router)
**Status:** ⚠️ Configurado, auth necessária  
**URL:** https://mice-factors-tables-identify.trycloudflare.com/v1  
**Modelo:** coding-quality (OpenRouter)  
**Erro:** AUTH_002 - Authentication required

**Funcionalidades:**
- Roteamento de modelos LLM
- Fallback entre providers
- Controle de quotas/custo
- Tunelamento Cloudflare

### 4. Hermes Agent (Executor)
**Status:** ✅ Conectado ao OmniRoute  
**Modelo:** coding-quality  
**Tools:** Terminal, File, Code, Browser, Computer Use  
**Integração:** MCP, Skills, Cron jobs

## Integração

### Fluxo de Dados
```
Usuário → Hermes Agent → OmniRoute → Model (coding-quality)
                ↓
         OpenHuman (memória/contexto)
                ↓
         dev-Brain (referência)
```

### Memory Tree
- Nodes: Conceitos, pessoas, tópicos
- Links: Relacionamentos
- Sources: Fontes de dados (GitHub, Vault, Sessões)
- Sync: Agendado (4h/12h/24h)

## Próximos Passos

1. **Autenticação OmniRoute** - Configurar token API
2. **Expansão do Grafo** - Adicionar mais nós de conhecimento
3. **GitHub Integration** - Mapear projetos ativos
4. **Workflows** - Configurar automações de ingestão
5. **Push dev-Brain** - Configurar auth GitHub

## Notas

- dev-Brain é REFERÊNCIA, não projeto ativo
- OpenHuman é o gerenciador principal de conhecimento
- Versionamento git mantém histórico de adições
- Fluxo de conhecimento: engineering fundamentals → patterns → ferramentas