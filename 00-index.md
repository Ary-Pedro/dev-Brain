---
token_policy: summary-first
type: moc
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: human
source: human
status: active
tags: [meta, moc]
---
# 00-index — Mapa do dev-Brain

> Map of Content — **inventário** do vault. Para navegar por intenção, use [[Home]]; para decidir qual cérebro consultar, [[routing]]; para a ordem do trabalho, [[_esteira]].

## 🧭 Como o Claude usa

1. [[routing]] — qual brain consultar por projeto
2. `know/` — boas práticas a aplicar (o COMO)
3. `map/` — onde fica cada projeto (o ONDE, resumido)
4. `graph/` — grafo de código (graphify)
5. [[flow]] — loop operacional (tasks/kanban/templates/decisions/journal)

## 📐 know/ — Governança (universal)

- [[_principles]] — como pensar antes de codar
- [[code-style]] · [[naming]] · [[docstrings]] · [[comments]]
- [[git-commits]] · [[testing]] · [[error-handling]] · [[security]] · [[performance]]
- [[corrections]] — vícios detectados a corrigir · [[_toolbox]] — skills/agents/plugins (auto)
- [[_mailerweb-access]] — 🔒 mailerweb-brain é SOMENTE LEITURA (regra dura)
- [[lessons]] — memória reutilizável (problema→solução keyworded) · `daily/` — diário de sessões
- [[utf8-console-versus-served-artifact]] — distinguir encoding do terminal, bytes UTF-8 e assets de servidores antigos.

### Por stack / domínio técnico
- [[python-django]] · [[java-spring]] · [[typescript-next]] · [[database]] (SQL/ORM) · [[frontend]] (UI/UX/a11y)

## 📦 projects/ — cards vivos (camada operacional)

Estado vivo de cada projeto (stack, repo_path, **token_weight**, brain_policy, próxima ação). O agente consulta ANTES de carregar contexto pesado.
- [[mailerweb-panel-v2-proj|panel-v2]] (crítico) · [[theds-panel-proj|theds]] (crítico) · [[mailerweb-portal-proj|portal]] · [[wiks-proj|wiks]] · [[meudinheiro-v2-proj|meudinheiro]] · [[dev-brain-proj|dev-Brain]]

## 🤖 agents/ — sub-agents

- [[mailerweb-bridge]] — ponte read-only pro domínio MailerWeb (lê mailerweb-brain, não duplica)
- [[dev-django]] · [[dev-spring]] · [[dev-next]] — devs sênior por stack
- **dev-dba** (banco/migration/query) · **dev-uiux** (UI/UX/a11y) · **dev-devops** (Docker/CI/deploy) · **project-watcher** (monitor de projetos)
- [[context-economist]] — decide o MENOR contexto p/ a tarefa (economia de token)
- [[brain-architect]] — mantém o vault (frontmatter, links, missing-links, @user)

> **Como usar/ativar cada agent + skill** (14 agents · 25 skills · cobre QA/back/front/dados/arquitetura) → [[toolbox-guide]] · gatilho→skill [[keyword-routing]] · MCP [[mcp-database]]. Inventário auto: [[_toolbox]].

> Padrão de metadata: [[_frontmatter]] (campo `audience: ai|human` controla o que entra no vetor/IA). Diagramas: [[_diagramas]].

## 📊 dashboards/ — leitura gerencial + operação

- [[Home|Home]] · [[projects.base|Projects (Bases)]] · [[projects-board|projetos (fallback gerado)]] · [[lessons-board|lições]] · [[pending-board|pendências]] · [[graph-health-board|saúde do grafo]]
- [[projects.base|Kanban Bases]] — status dos project cards · comando `Project Manager: Open dashboard` — execução em `work/projects/`
- [[tasks-board|board de checklists]] · [[tasks-open|tarefas abertas]] · [[ai-triggers|contrato da fila IA]] · [[tags-board|tags]]

## ⚖️ decisions/ — ADRs (decisões arquiteturais)

Escolha estrutural datada e **imutável** (o POR QUÊ). Ver [[decisions/README\|decisions]] · template em [[_template]].
- [[0001-dois-cerebros-mailerweb-readonly|ADR-0001]] dois cérebros / read-only · [[0002-dashboards-plugin-free|ADR-0002]] dashboards sem plugin · [[0004-mcp-obsidian-local-rest-api-2026-09|ADR-0004]] MCP Obsidian · [[0005-operacao-de-projetos-e-triggers-ia-2026-09|ADR-0005]] projetos/triggers

## 🗺️ map/ — Inventário do devSpace

### catálogo — Ferramentas Open Source (market-validated)
- [[ai-tools-catalog]] — **276 ferramentas** em 15 categorias, validadas via pesquisa de mercado 2026-09-15. Inclui viabilidade, licença, coesão e matriz de decisão.

### mailerWeb (universo — domínio em `mailerweb-brain`)
- [[mailerweb-panel-v2]] — Django 5 multi-tenant (brain de domínio: `mailerweb-brain`)
- [[mailerweb-portal]] · [[theds-panel]] · [[wiks]]

### projeto (independentes — só dev-Brain)
- [[prontuario]] — Java/Spring
- [[faculdade-alessandro]] — Java/Spring
- [[faculdade-atvdd]] — integradora
- [[meudinheiro-v2]] — Next.js/TS
- [[tcc]] — Engenharia Criptográfica (Security by Design + Shift-Left + DevSecOps, 6 fases, 7 pontos de revisão)

## 🕸️ graph/ — graphify + camada semântica

- [[00-graph-index]] — visão-texto dos grafos (1 nó-resumo por repo)
- [[hybrid-views]] — 3 visões: links (Obsidian) · estrutura (graphify) · semântica (vector map)
- [[_strategy]] — policy-brain vs task-brain + matriz link×vetor×graphify

Build: `bash graph/build-all.sh` · resumos: `python graph/summarize.py` · merge global: `graphify merge-graphs`.
