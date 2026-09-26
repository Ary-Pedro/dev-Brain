---
type: meta
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: ai
source: ai
status: active
token_policy: summary-first
tags: [meta, toolbox]
---

# _toolbox — skills, agents, plugins disponíveis

> Gerado automaticamente pelo hook `dev-brain-sync.js` a cada SessionStart.
> NÃO editar à mão — reescrito toda sessão. Drift registrado em `.sync/changelog.md`.
>
> dev-Brain usa esta lista para **sugerir** skill/plugin/agent certo por tarefa. Ver [[routing]].

Última sync: 2026-09-26T05:10:30.086Z

## Índice de gatilhos (por fase)

### descobrir

- `process-modeling` — requisito ambíguo, "qual o fluxo"
- `graphify` — pergunta sobre arquitetura/relação de arquivo
- `context-economist (agent)` — decidir menor conjunto de contexto a carregar
- `cavecrew-investigator (agent)` — onde está X, o que chama Y
- `mailerweb-bridge (agent)` — domínio MailerWeb sem varrer o monolito

### desenhar

- `architecture-modeling` — estruturar sistema/módulo, decisão de design
- `db-design` — modelar tabela/relação, planejar migration
- `api-design` — desenhar/revisar endpoint ou contrato HTTP
- `design-patterns` — refatorar if/switch crescente, aplicar padrão
- `backend-layering` — de quem é essa responsabilidade (camadas)
- `solid` — projetar classe/módulo, revisar acoplamento
- `poo` — modelar domínio, herança vs composição
- `architect (agent)` — arquitetura de feature complexa, tradeoff
- `impeccable:shape` — planejar UX/UI antes de código, brief de design

### implementar

- `python-clean` — codar/refatorar serviço Python/Django
- `frontend-ui` — construir/revisar tela ou componente
- `a11y` — acessibilidade, teclado, leitor de tela
- `fullstack-feature` — feature ponta a ponta, do front ao banco
- `cavecrew-builder (agent)` — edição cirúrgica, 1-2 arquivos, escopo óbvio
- `dev-django / dev-next / dev-spring (agent)` — codar na stack específica
- `dev-dba (agent)` — query, migration, índice, N+1
- `impeccable` — craft de UI/front — polish, critique, audit, layout

### validar

- `code-audit` — auditar diff/branch antes do merge
- `qa-review` — gate ISO-25010, critério de aceite
- `release-readiness` — pronto pra release, go/no-go
- `refactor` — melhorar código sem mudar comportamento
- `cavecrew-reviewer (agent)` — revisar diff/branch/arquivo por bug
- `qa-engineer (agent)` — validar prontidão antes de merge
- `infra-security` — webhook, auth, exposição de serviço

### documentar

- `journal` — fim de sessão, registrar o que foi feito
- `prompt-library` — preparar tarefa pra IA, padronizar entrada
- `brain-architect (agent)` — saúde do dev-Brain, frontmatter, missing-links

### contínuo

- `task-observer` — observar sessão, capturar correção/padrão
- `agent-workbench` — gerar routing card (skill+agent+MCP)
- `caveman` — comunicação comprimida, economizar token

## Skills (48)

| Skill | Descrição | Origem |
|-------|-----------|--------|
| `a11y` | Auditoria e aplicação de acessibilidade (WCAG) em UI — HTML semântico, teclado, foco, contraste, for | user |
| `agent-workbench` |  | user |
| `api-design` | Desenho de API/contrato — recursos REST, verbos/status corretos, formato de erro consistente, idempo | user |
| `architecture-modeling` | Converte pedido ambíguo de arquitetura/modelagem em guia de design conceitual, lógico e físico — fro | user |
| `backend-layering` | Revisa/modela backend em camadas com fronteiras explícitas — transport (controller), domínio (servic | user |
| `brainstorming` | You MUST use this before any creative work - creating features, building components, adding function | plugin |
| `code-audit` | Audita plano, diff ou branch em 6 dimensões — correção, segurança, concorrência, performance, observ | user |
| `data-analysis` | Estrutura coleta de dados, métricas, gráficos e interpretação quantitativa com grão (grain) explícit | user |
| `db-design` | Desenha schema e plano de migration a partir de processo de negócio, atores e padrões de acesso (sem | user |
| `dba-basic` | Revisa entidades, chaves, índices e decisões de SQL quando NÃO há acesso a banco vivo — análise está | user |
| `dba-mcp` | Inspeciona schema de banco VIVO via MCP de banco de dados (read-only) e transforma os achados em gui | user |
| `design-patterns` | Catálogo de padrões de projeto aplicado — quando USAR e quando EVITAR (GoF + arquiteturais como Repo | user |
| `devops-delivery` | Modela/revisa CI/CD, containers, ambientes, secrets, rollout, rollback, observabilidade e validação  | user |
| `dispatching-parallel-agents` | Use when facing 2+ independent tasks that can be worked on without shared state or sequential depend | plugin |
| `executing-plans` | Use when you have a written implementation plan to execute in a separate session with review checkpo | plugin |
| `finishing-a-development-branch` | Use when implementation is complete, all tests pass, and you need to decide how to integrate the wor | plugin |
| `frontend-ui` | Implementa/revisa fluxos de UI com atenção a acessibilidade, responsividade, os 4 estados, copy, tip | user |
| `fullstack-feature` | Estrutura ou revisa uma feature que cruza UI, backend, contratos, dados, validação e rollout — pra i | user |
| `graphify` | Use for any question about a codebase, its architecture, file relationships, or project content — es | user |
| `infra-security` | Revisa backend/integração quanto a fronteiras de protocolo, controle de acesso, fronteiras de confia | user |
| `javascript-platform` | Revisa/modela trabalho em JavaScript/TypeScript de plataforma — browser, Node.js, PWA, React Native, | user |
| `journal` | Resume a sessão atual no dev-Brain — cria/atualiza a daily note (problema→solução, decisões, keyword | user |
| `mailerweb-domain` | Aplica as regras de domínio MailerWeb — consentimento/opt-in, quotas/rate, webhooks, deliverability  | user |
| `plannotator` | Reference for using the Plannotator CLI: plan review, code review, annotating files, URLs, folders,  | user |
| `plannotator-annotate` | Open Plannotator's annotation UI for a markdown file, HTML file, URL, or folder and then respond to  | user |
| `plannotator-last` | Open Plannotator on the latest rendered assistant message and use the returned annotations to revise | user |
| `plannotator-review` | Open Plannotator's browser-based code review UI for the current worktree or a pull request URL, then | user |
| `poo` | Modelagem orientada a objetos de qualidade — encapsulamento, composição sobre herança, coesão/acopla | user |
| `process-modeling` | Transforma ambiguidade de processo de negócio em artefatos — documento de visão, mapa de stakeholder | user |
| `prompt-library` | Transforma pedido vago em prompt curto e reutilizável com as skills certas, agents, testes e critéri | user |
| `python-clean` | Implementa/refatora serviços Python com contratos fortes, funções pequenas, erros explícitos, type h | user |
| `qa-review` | Gate de QA padronizado (ISO/IEC 25010) — valida prontidão de entrega nas 6 dimensões de qualidade (a | user |
| `receiving-code-review` | Use when receiving code review feedback, before implementing suggestions, especially if feedback see | plugin |
| `refactor` | Workflow de refatoração SEGURA — rede de testes de caracterização, passos pequenos reversíveis, verd | user |
| `release-readiness` | Avalia se uma mudança está REALMENTE pronta p/ merge/release/deploy — cobertura de escopo, evidência | user |
| `requesting-code-review` | Use when completing tasks, implementing major features, or before merging to verify work meets requi | plugin |
| `solid` | Aplica e audita os 5 princípios SOLID em código OO (Python/Java/TypeScript). Use ao projetar uma cla | user |
| `subagent-driven-development` | Use when executing implementation plans with independent tasks in the current session | plugin |
| `systematic-debugging` | Use when encountering any bug, test failure, or unexpected behavior, before proposing fixes | plugin |
| `task-observer` | Monitors task execution for skill improvement opportunities. Use this skill | user |
| `test-driven-development` | Use when implementing any feature or bugfix, before writing implementation code | plugin |
| `uiux-basic` | Análise de UX/UI sem ferramenta externa — qualidade de fluxo, avaliação heurística, carga cognitiva, | user |
| `uiux-figma` | Extrai guia de UX/UI do Figma via MCP quando o arquivo de design é a fonte de verdade — tokens, layo | user |
| `using-git-worktrees` | Use when starting feature work that needs isolation from current workspace or before executing imple | plugin |
| `using-superpowers` | Use when starting any conversation - establishes how to find and use skills, requiring skill invocat | plugin |
| `verification-before-completion` | Use when about to claim work is complete, fixed, or passing, before committing or creating PRs - req | plugin |
| `writing-plans` | Use when you have a spec or requirements for a multi-step task, before touching code | plugin |
| `writing-skills` | Use when creating new skills, editing existing skills, or verifying skills work before deployment | plugin |

## Agents (13)

| Agent | Descrição | Origem |
|-------|-----------|--------|
| `agent-sdk-verifier-py` | Use this agent to verify that a Python Agent SDK application is properly configured, follows SDK bes | plugin |
| `agent-sdk-verifier-ts` | Use this agent to verify that a TypeScript Agent SDK application is properly configured, follows SDK | plugin |
| `cavecrew-builder` | Surgical 1-2 file edit. Typo fixes, single-function rewrites, mechanical | plugin |
| `cavecrew-investigator` | Read-only code locator. Returns file:line table for "where is X defined", | plugin |
| `cavecrew-reviewer` | Diff/branch/file reviewer. One line per finding, severity-tagged, no praise, | plugin |
| `code-simplifier` | Simplifies and refines code for clarity, consistency, and maintainability while preserving all funct | plugin |
| `dev-django` | Dev sênior Python/Django. Use quando a tarefa for codar/revisar/refatorar Python/Django (projetos: m | user |
| `dev-uiux` | Dev de UI/UX & front craft sênior. Use quando a tarefa tocar interface, acessibilidade (WCAG/a11y),  | user |
| `impeccable-asset-producer` | Produces clean reusable raster assets from approved Impeccable mock references without redesigning t | plugin |
| `impeccable-documenter` | Records DESIGN.md and its sidecar from a finished Impeccable build, deriving the design system from  | plugin |
| `impeccable-finish-reviewer` | Reviews a finished Impeccable build against its direction contract, the approved comp, and the chose | plugin |
| `impeccable-manual-edit-applier` | Applies leased Impeccable live manual copy-edit batches to source and returns canonical Apply result | plugin |
| `mailerweb-bridge` | Ponte read-only para o domínio MailerWeb. Responde "onde está X", "o que é o fluxo Y", "qual a regra | user |

## Plugins (8)

- `caveman@caveman`
- `claude-mem@thedotmack`
- `impeccable@impeccable`
- `obsidian@obsidian-skills`
- `superpowers@claude-plugins-official`
- `code-simplifier@claude-plugins-official`
- `claude-md-management@claude-plugins-official`
- `agent-sdk-dev@claude-plugins-official`

## Commands (0)

_nenhum_
