---
type: note
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: human
status: active
last_verified: 2026-09-01
token_policy: full
tags: [meta, automation, obsidian]
---

# Plugins Obsidian — stack curada

> Estado canônico da configuração. Decisões de arquitetura: [[0003-stack-e-fluxo-2026-06]]. Histórico anterior permanece no Git.

## Estado atual

| Grupo | Plugins | Papel |
|---|---|---|
| Captura e navegação | `homepage` · `recent-files-obsidian` · `obsidian-day-planner` | Home operacional, recentes e planejamento diário |
| Estrutura | `templater-obsidian` · `obsidian-linter` · `metadata-menu` | Templates e Properties/frontmatter consistentes |
| Consulta e execução | `dataview` · `obsidian-tasks-plugin` · `obsidian-kanban` · `kanban-bases-view` · `project-manager` | Consultas, checklists, Bases Kanban e projetos/tarefas com Gantt/tempo |
| Conhecimento visual | `breadcrumbs` · `excalibrain` · `obsidian-excalidraw-plugin` · `mermaid-tools` | Hierarquia por links, grafo local e edição de diagramas Markdown/Excalidraw |
| Organização visual | `obsidian-icon-folder` · `pexels-banner` · `tag-wrangler` · `obsidian-custom-frames` | Ícones, banners, tags e frames opcionais |
| Integração local | `obsidian-advanced-uri` · `obsidian-local-rest-api` | Deep-links e MCP/REST vivo, publicado somente no loopback do host |

Fonte da verdade:

- Ativação: `.obsidian/community-plugins.json`.
- Versões/IDs: `.obsidian/plugins/<id>/manifest.json`.
- Restauração: `bash scripts/install-plugins.sh`.

> [!warning] Segurança
> Plugins comunitários executam código de terceiros. Releases são baixadas dos repositórios mapeados em `scripts/install-plugins.sh`. Não versionar tokens ou chaves. Pixel Banner usa imagens locais por padrão; API remota não foi configurada. Local REST API usa HTTPS e bearer token; `data.json` permanece ignorado.

## Projetos: solução adotada

Duas camadas, sem misturar schemas:

1. `projects/*.md`: cards canônicos de contexto/routing da IA.
2. `work/projects/`: projetos e tarefas operacionais do **Project Manager**.
3. [[projects.base|Projects]]: tabela, cards e `Kanban Bases View` agrupado por `status`.
4. [[projects-board]]: Dataview + fallback estático gerado.
5. `customFields.project_ref`: liga tarefa operacional ao card canônico.

Config Project Manager: pasta `work/projects`, pessoas `work/people`, view inicial Kanban, notificações em 2 dias e campos `project_ref`, `ai_trigger`, `ai_action`. Contrato: [[ai-triggers]]. Decisão: [[0005-operacao-de-projetos-e-triggers-ia-2026-09]].

O antigo plugin comunitário **Obsidian Projects** continua vetado/descontinuado. Não reinstalar.

## Kanban e Tasks

- Board principal: [[tasks-board]].
- Consulta consolidada: [[tasks-open]].
- Tarefa operacional recebe `#task`; checklist de referência não.
- Formato recomendado:

```text
- [ ] Texto objetivo #task #projeto/<slug> 🔼 📅 YYYY-MM-DD
```

O `#task` evita misturar TODO real com checklists de documentação em `know/`.

## Home e fechamento da última aba

`homepage` abre [[Home]]:

- ao iniciar o vault;
- ao ficar sem notas abertas (`openWhenEmpty`);
- substituindo as abas restauradas somente no startup.

Configuração: `.obsidian/plugins/homepage/data.json`.

## Tags, templates e banners

- Tags: convenção e consulta em [[tags-board]]. Renomear com Tag Wrangler; evitar busca/substituição cega.
- Daily: `templates/daily.md`, pasta `daily/`, formato `YYYY-MM-DD`.
- Projetos: Templater aplica `templates/project-card.md` em `projects/`.
- Sessões: `templates/session.md`, com pendências marcadas `#task`.
- Anexos novos: `assets/attachments/`.
- Banners locais: `assets/banners/`; frontmatter usa a propriedade `banner` com wikilink do arquivo e `banner-y`.

## Core necessário

Manter ligados:

- Bases
- Daily Notes
- Properties
- Templates
- Backlinks
- Graph
- Tags
- File Recovery

## Plugins novos — limites

| Plugin | Uso | Limite/fallback |
|---|---|---|
| `kanban-bases-view` 0.10.2 | mover cards por `status` em Bases | atualiza frontmatter; Markdown segue canônico |
| `project-manager` 2.1.0 | Kanban, Gantt, dependências e tempo | somente `work/`; catálogo indicava ainda sem revisão manual da equipe Obsidian |
| `breadcrumbs` 4.21.11 | relações `up/down/same/next/prev` | links/frontmatter são fonte |
| `excalibrain` 0.2.18 + Excalidraw 2.26.4 | vizinhança visual | 30 itens; ignora runtime/assets/graph; anexos ocultos |
| `mermaid-tools` 1.4.1 | toolbar de edição | Mermaid nativo renderiza sem plugin |
| `obsidian-custom-frames` 2.6.0 | frames sob demanda | `frames: []`; nenhuma URL/cookie externo configurado |

## Adiados ou evitados

| Item | Decisão |
|---|---|
| `smart-connections`, agentes/RAG locais | Adiado: duplicam `vector-map.py`, context-packet e MCP |
| `tasknotes`, outros gestores de projeto/tempo | Não usar agora: duplicam Tasks, Day Planner e Project Manager |
| `obsidian-projects` | Não usar: descontinuado |
| MCP Connector (`istefox`) | Não usar no Docker atual: listener loopback interno exige bridge adicional |
| `MarkusPfundstein/mcp-obsidian` | Não usar: Local REST API 5.1 já fornece MCP nativo |
| `obsidian-3d-graph`, `juggl` | Ganho visual sem ganho operacional suficiente |

## Histórico de avaliação

A primeira shortlist, registrada em junho de 2026, citava QuickAdd, Smart Connections, Omnisearch e Text Extractor como candidatos e dizia que instalação seria manual. Esse trecho não representa mais o estado atual:

- Git já é usado neste vault.
- Instalação/restauração passou a ser automatizada pelo script local.
- Smart Connections foi adiado pela ADR-0003.
- QuickAdd não foi adotado; Templater + Daily Notes atendem a captura atual.
- Metadata Menu e Advanced URI saíram de “recomendados” para ativos.
- Homepage, Pixel Banner e Tag Wrangler foram adicionados para cobrir navegação, banners e manutenção de tags.

## Critérios

1. Função clara e única.
2. Arquivos continuam úteis sem plugin.
3. Porta/API somente em loopback do host, com autenticação e TLS.
4. Sem chave remota ou local versionada.
5. Toda extensão nova precisa justificar custo, risco e fallback.

## MCP/REST adotado

- Plugin: `obsidian-local-rest-api` 5.1.0.
- Windows/UI: `https://127.0.0.1:27124/mcp/`.
- Docker/REST: `https://127.0.0.1:27125`, publicado de `27124`.
- Codex no WSL: `http://127.0.0.1:27126/mcp/`, publicado de `27123`, loopback e bearer obrigatórios.
- Filesystem continua fallback.
- Decisão e teste: [[0004-mcp-obsidian-local-rest-api-2026-09]] · [[mcp-obsidian]].
