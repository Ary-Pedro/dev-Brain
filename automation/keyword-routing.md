---
type: note
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: human
status: stable
last_verified: 2026-06-23
token_policy: full
tags:
  - meta
  - routing
  - skills
  - agents
  - know
  - frontend
  - ui
  - ux
  - a11y
  - stack
confidence: high
---
# 🎯 Bem-vindo ao dev-Brain!

## Como criar sua primeira nota (3 passos):

### Passo 1: Aperte Ctrl + N
(Isso abre uma nota nova em branco)

### Passo 2: Dê um título
Digite: `Minha Primeira Nota`
Aperte Enter

### Passo 3: Comece a escrever
Digite seu conteúdo normalmente!

---

## Atalhos úteis:

| Tecla | Faz |
|-------|-----|
| Ctrl + N | Nova nota |
| Ctrl + O | Abrir nota |
| Ctrl + S | Salvar |
| Ctrl + P | Ver todos os comandos |

---

## Suas pastas:

📁 **agents** - Notas sobre agentes IA
📁 **automation** - Automações
📁 **docker** - Docker
📁 **decisions** - Decisões
📁 **projects** - Projetos
📁 **scripts** - Scripts
📁 **templates** - Modelos

---

## Próximo passo:

Agora crie uma nota! Pressione **Ctrl + N** e comece a escrever.

Se tiver dúvida, me pergunte: *"como faço X"* que eu explico!

---
*Criado em: 13/08/2026*

# frontend — padrão de UI/UX & front craft

> O **COMO** construir interface de qualidade no `devSpace` (React/Next, e qualquer front). Complementa [[typescript-next]], [[code-style]], [[performance]]. Padrão inviolável — ver [[routing]].

## 1. Componente
- Um componente = uma responsabilidade. Apresentação separada de dados/efeito (container vs view). Props tipadas e mínimas; sem prop booleana que vira N modos (= N componentes).
- Estado o mais **local** possível; subir só quando compartilhado. Server state ≠ UI state (não duplicar dado do servidor em useState).
- Composição > herança/config gigante. Children/slots em vez de mil props.

## 2. Os 4 estados (sempre)
Toda tela que busca dado trata: **loading · erro · vazio · sucesso**. Vazio e erro não são opcionais — são o caminho mais comum no mundo real. Skeleton no loading, mensagem acionável no erro, CTA no vazio.

## 3. Acessibilidade (WCAG — não-negociável)
- HTML semântico primeiro (`button`, `nav`, `label`); ARIA só quando o nativo não cobre.
- Tudo operável por **teclado**; foco visível; ordem de tab lógica; `aria-live` p/ feedback assíncrono.
- Contraste ≥ 4.5:1 (texto). `alt` em imagem com conteúdo, `alt=""` em decorativa. Form: `label` ligado ao input, erro associado por `aria-describedby`.
- Não comunicar só por cor. Respeitar `prefers-reduced-motion`.

## 4. Responsividade & design system
- Mobile-first; breakpoints por conteúdo, não por device. Unidades relativas (`rem`/`%`/`clamp`), `max-width:100%` em mídia.
- Tokens (cor/espaço/tipo) > valores mágicos espalhados. Reusar do design system; não recriar botão.

## 5. Performance percebida
- Bundle: code-split por rota, lazy em pesado, tree-shake. Imagem otimizada (tamanho/format/lazy).
- Evitar re-render desnecessário (memo só com perfil, não preventivo). Otimização prematura é cheiro ([[_principles]]).
- Core Web Vitals: LCP (conteúdo principal cedo), CLS (reserve espaço — sem layout shift), INP (interação responsiva).

## 6. Anti-padrões
- `div` clicável sem role/teclado · só estado de sucesso (sem loading/erro/vazio) · cor como único sinal · estado global pra tudo · `useEffect` pra derivar o que dá pra computar no render · texto fixo sem i18n quando o projeto exige.

Ver também: [[typescript-next]] · [[code-style]] · [[performance]] · [[testing]] · [[_principles]].

# keyword-routing — gatilho → skill/agent

> Mapa de ativação por palavra-chave. Agents despacham pela `description`; skills por `/nome` ou auto-trigger. Guia completo: [[toolbox-guide]]. Roteamento de cérebro: [[routing]].

## Por intenção
| Gatilho (pt/en) | Skill | Agent |
|---|---|---|
| projeto, prazo, prioridade, tempo, kanban, gantt | `/process-modeling` `/architecture-modeling` | architect |
| fila IA, trigger, ai_trigger, ai_action | `/infra-security` `/process-modeling` | architect · security-auditor |
| requisito, fluxo, regra de negócio, caso de uso, levantar | `/process-modeling` | process-analyst |
| arquitetura, como estruturar, design, tradeoff | `/architecture-modeling` `/design-patterns` | architect |
| feature completa, do front ao banco, end-to-end | `/fullstack-feature` | architect → devs |
| backend, endpoint, controller, service, repository, DTO | `/backend-layering` `/api-design` | dev-django · dev-spring |
| python, refatorar serviço, clean | `/python-clean` `/refactor` | dev-django |
| SOLID, acoplamento, responsabilidade | `/solid` | architect · reviewer |
| POO, herança vs composição, modelo de domínio | `/poo` | architect |
| schema, modelar dados, migration (conceitual) | `/db-design` | dev-dba |
| revisar SQL/migration/query (estático) | `/dba-basic` | dev-dba |
| schema vivo, banco real, drift | `/dba-mcp` (MCP) | dev-dba |
| UI, tela, componente, layout | `/frontend-ui` | dev-uiux · dev-next |
| UX, usabilidade, fluxo de tela | `/uiux-basic` | dev-uiux |
| Figma, implementar design, design-to-code | `/uiux-figma` (Figma MCP) | dev-uiux |
| acessibilidade, a11y, WCAG, teclado, leitor | `/a11y` | dev-uiux |
| browser vs server, runtime JS, edge, RN, bundle | `/javascript-platform` | dev-next |
| Docker, CI/CD, deploy, pipeline, rollout | `/devops-delivery` | dev-devops |
| segurança, authz, webhook, segredo, CORS, trust | `/infra-security` | dev-devops · security-auditor |
| auditar, code audit, revisar PR a fundo | `/code-audit` | qa-engineer · code-reviewer |
| QA, qualidade, critério de aceite, teste | `/qa-review` | qa-engineer |
| pronto?, go/no-go, release, deploy | `/release-readiness` | qa-engineer |
| métrica, KPI, analisar dados, gráfico | `/data-analysis` | data-analyst |
| domínio MailerWeb, consentimento, quota, deliverability | `/mailerweb-domain` | mailerweb-bridge |
| montar prompt, padronizar pedido pra IA | `/prompt-library` | context-economist |
| grafo de código, quem chama quem | `/graphify` | context-economist |
| fim de sessão, registrar aprendizado | `/journal` | — |
| comprimir saída / subagent cirúrgico | `/caveman` `/cavecrew` | cavecrew-* |

> Regra: **1 tarefa → 1 agent dono**; agent puxa as skills da coluna. Não rodar todos os agents sempre (custo). Antes de contexto pesado → [[context-economist]]. Domínio MailerWeb sempre read-only ([[_mailerweb-access]]).

Ver [[toolbox-guide]] · [[routing]] · [[flow]] · [[_toolbox]].
