---
type: meta
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: ai
source: human
status: active
last_verified: 2026-08-18
token_policy: full
tags: [meta, toolbox, cost]
---

# Política de ativação sob demanda (plugins/agents/skills)

> Decisão de 2026-08-18: reduzir overhead fixo de contexto por turno em `~/.claude/settings.json`
> global. Motivo: auditoria de 30 sessões do projeto mailerweb.panel.v2 mostrou plugins/agents
> carregados sempre, mas usados quase nunca — cada um cobra tokens fixos em TODO turno,
> multiplicado por centenas/milhares de turnos por sessão longa.

## Dado que motivou (30 sessões, mailerweb.panel.v2, 2026-08-18)

Contagem de invocação real via `tool_use` nos transcripts (`~/.claude/projects/*/[[uuid]].jsonl`):

- Skills explicitamente invocadas: `claude-mem:timeline-report` (1), `update-config` (1),
  `superpowers:systematic-debugging` (1). Todo o resto de 94 skills listadas: **0**.
- Agents invocados: `fork` (11), `caveman:cavecrew-investigator` (8), `dev-django` (6), `Plan` (4),
  `Explore` (4), `dev-uiux` (3), `caveman:cavecrew-reviewer` (1). Os outros 11 agents custom
  globais: **0**.

## Estado padrão (sempre ligado, não desligar sem pedido explícito)

- `caveman@caveman` — modo de comunicação pinado "full" por instrução direta do usuário.
- `claude-mem@thedotmack` — sustenta MEMORY.md/auto-memory; toda a memória entre sessões depende
  disso.
- Agents `dev-django`, `dev-uiux` — uso real confirmado no projeto principal.
- Agent `mailerweb-bridge` — mantido por **mandato de domínio explícito** (ver [[_mailerweb-access]]
  e routing.md), mesmo com 0 invocações diretas na amostra — decisão de risco (evitar duplicar
  contexto do monolito), não de frequência.

## Desligado por padrão (`enabledPlugins: false` em `~/.claude/settings.json`)

`impeccable`, `obsidian-skills`, `agent-sdk-dev`, `code-simplifier`, `claude-md-management`,
`superpowers`. Todos com 0-1 uso real em 30 sessões.

## Agents movidos para `~/.claude/agents.disabled/`

`architect`, `brain-architect`, `context-economist`, `data-analyst`, `dev-dba`, `dev-devops`,
`dev-next`, `dev-spring`, `process-analyst`, `project-watcher`, `qa-engineer`. Arquivo intacto,
só fora do diretório que o harness varre no boot — mover de volta reativa.

## Rotina obrigatória — sugerir, não substituir em silêncio

Isto é **rotina fixa do dev-Brain, não julgamento opcional do Claude**: antes de fechar qualquer
resposta/tarefa, checar se a ferramenta ideal para o pedido está na lista de "desligado por padrão"
acima. Se estiver:

- **Obrigatório sinalizar ao usuário** que a ferramenta certa está desligada e oferecer o fluxo de
  ativação abaixo — nunca simplesmente pegar a ferramenta mais parecida que está ligada e seguir
  como se fosse equivalente (ex.: usar `dev-django` genérico pra tarefa que pede `dev-spring`,
  ou tentar montar uma imagem à mão em vez de sinalizar que `impeccable`/Figma cobriria melhor).
- Isso vale mesmo quando dá pra "resolver do jeito difícil" sem a ferramenta — o ponto é o usuário
  decidir se vale reativar, não o Claude decidir por ele que vale contornar.
- Exceção: pedido claramente trivial que nenhuma ferramenta desligada cobre melhor — aí não tem o
  que sinalizar.

## Fluxo de ativação sob demanda

Quando uma tarefa em qualquer projeto do devSpace precisar de um plugin/agent/skill desligado:

1. **Identificar a necessidade** — não adivinhar; se a tarefa claramente pede o que só aquele
   plugin/agent cobre (ex.: usuário pede design em Figma/Canva → precisa `impeccable`; pede rewrite
   Spring Boot → precisa `dev-spring`), sinalizar antes de tentar contornar com ferramenta errada.
2. **Registrar um plano curto** em `dev-Brain/plans/<data>-ativacao-<nome>.md`: o que precisa ligar,
   por quê, e o que vai ser feito assim que a sessão reiniciar com a ferramenta ativa.
3. **Editar a config**: `enabledPlugins` em `~/.claude/settings.json` para `true`, e/ou mover o
   arquivo do agent de `~/.claude/agents.disabled/` de volta para `~/.claude/agents/`.
4. **Avisar o usuário que precisa reiniciar/começar nova conversa** — plugin e skill listing só
   recarregam no `SessionStart`; não existe hot-reload no meio da sessão (confirmado no schema de
   settings — o watcher de `.claude/` só reage a diretórios já presentes no início da sessão).
5. Na sessão nova, ler o plano salvo em `dev-Brain/plans/` e seguir a partir dali.

## Reauditoria

Reavaliar frequência de uso periodicamente (sugestão: a cada ~30 sessões ou mensal) repetindo a
contagem de `tool_use` nos transcripts do projeto ativo. Se um plugin/agent desligado voltar a ser
usado com frequência, promover de volta ao estado padrão "sempre ligado" — esta nota deve refletir
o uso real, não ficar congelada na medição de 2026-08-18.

Ver [[_toolbox]] (inventário auto-gerado pelo hook `dev-brain-sync.js`) para a lista completa de
ferramentas disponíveis, e [[routing]] para quando usar cada uma.
