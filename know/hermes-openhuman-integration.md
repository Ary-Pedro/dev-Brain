---
tags: [integration, hermes, openhuman, status]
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

# Hermes + OpenHuman Integration Status

> Sistema integrado e alinhado para uso em D:/programação

## Visão Geral

```
┌─────────────────────────────────────────────────────────────┐
│                      HERMES AGENT                           │
│  (Executor CLI + Background Tasks)                          │
└─────────────────────────────────────────────────────────────┘
                          │
                          │ MCP (stdio)
                          ▼
┌─────────────────────────────────────────────────────────────┐
│                    OPENHUMAN MCP                            │
│  C:/Users/pedro/openhuman_mcp.py                            │
│  - memory.search                                            │
│  - memory.recall                                            │
│  - tree.read_chunk                                          │
│  - tree.browse                                              │
│  - tree.top_entities                                        │
│  - tree.list_sources                                        │
└─────────────────────────────────────────────────────────────┘
                          │
                          │ SQLite
                          ▼
┌─────────────────────────────────────────────────────────────┐
│                    OPENHUMAN GUI                            │
│  http://127.0.0.1:7788                                      │
│  - Brain (memória visual)                                   │
│  - Graph (grafo de conexões)                                │
│  - Sources (fontes de dados)                                │
│  - Workflows (automações)                                   │
└─────────────────────────────────────────────────────────────┘
                          │
                          │ Vault
                          ▼
┌─────────────────────────────────────────────────────────────┐
│                    MEMÓRIA (SQLite)                         │
│  ~/.openhuman/memory_tree/chunks.db                         │
│  - 218 chunks                                               │
│  - 8 sources                                                │
│  - 35 entidades                                             │
└─────────────────────────────────────────────────────────────┘
```

## Componentes Configurados

### 1. Hermes Agent
**Status:** ✅ Ativo  
**Config:** `~/AppData/Local/hermes/config.yaml`  
**MCP:** OpenHuman (enabled: true)  
**Modelo:** coding-quality  
**Tools:** Terminal, File, Code, Browser, Computer Use

### 2. OpenHuman MCP Server
**Status:** ✅ Configurado  
**Script:** `C:/Users/pedro/openhuman_mcp.py`  
**Database:** `~/.openhuman/memory_tree/chunks.db`  
**Schema:** chunks, entities, sources

### 3. OpenHuman GUI
**Status:** ✅ Rodando (v0.63.7)  
**API:** http://127.0.0.1:7788  
**Interface:** Brain, Graph, Sources, Workflows, Chat  
**Processos:** Múltiplas instâncias ativas

### 4. Base de Conhecimento
**Total:** 218 chunks  
**Sources:**
- system-auto: 125 chunks (heartbeat, status)
- chat-history: 49 chunks (sessões anteriores)
- dev-brain: 22 chunks (referência técnica)
- D:/programação: 17 chunks (projetos)
- hermes/openhuman/omniroute: 1 chunk cada

## Projetos Mapeados (D:/programação)

### Python (9 projetos)
| Projeto | Arquivos | Descrição |
|---------|----------|-----------|
| ABAP-RJ-Vers2.0 | 24k+ | Sistema ABAP |
| api_omi | - | API Omie |
| beta_test | - | Testes |
| controleArquivos | - | Gestão de arquivos |
| frameWork - langChain | - | Framework LangChain |
| samuel_omie | - | Integração Omie |
| selenium_test | - | Automação Selenium |
| setup_DeAaZTour | - | Setup Django |
| Setup_Django_pratica | - | Django práticas |

### React (7 projetos)
| Projeto | Arquivos | Descrição |
|---------|----------|-----------|
| aulas | - | Material didático |
| MODELO_HTML | - | Template HTML |
| modelo_react | - | Template React |
| Portfolio | - | Portfólio |
| winter-code-canvas | - | Canvas interativo |
| winter-wave-portfolio | - | Portfólio wave |

### Trabalho (2 arquivos)
| Arquivo | Descrição |
|---------|-----------|
| main.py | Script principal |
| notas.txt | Anotações |

## Integração

### Fluxo de Dados
```
1. Usuário faz request via Hermes CLI
2. Hermes consulta OpenHuman MCP para contexto
3. OpenHuman busca em SQLite (chunks.db)
4. Resultados retornam para Hermes
5. Hermes executa ação
6. Resultado é salvo como novo chunk
```

### Tools Disponíveis (via MCP)
```python
# Busca por palavras-chave
memory.search(query="selenium", k=10)

# Recall semântico
memory.recall(query="testes automatizados")

# Ler chunk específico
tree.read_chunk(chunk_id="...")

# Navegar por fontes
tree.browse(source="D:/programação/Python/selenium_test")

# Entidades mais relevantes
tree.top_entities(limit=10)

# Listar fontes
tree.list_sources()
```

## Próximos Passos

1. **Expansão do Grafo** - Adicionar mais conexões entre projetos
2. **Workflows** - Configurar automações de ingestão
3. **Search Semântico** - Melhorar recall com embeddings
4. **Sincronização** - Auto-sync de mudanças em D:/programação

## Notas

- dev-Brain = referência técnica (versionado em git)
- OpenHuman = gerenciador principal de memória
- D:/programação = localização dos projetos ativos
- Hermes + OpenHuman = integração via MCP