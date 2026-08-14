---
type: meta
scope: global
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: human
status: active
last_verified: 2026-08-13
token_policy: full
tags: [meta, esteira, routing]
---

# _esteira — do pedido à entrega

> Ordem canônica. Se um passo não foi feito, o próximo decide com informação faltando.
> Isto não substitui [[routing]] (que decide **qual cérebro**) — encadeia o que vem depois.

## A esteira

```
1. INTENÇÃO   o que o usuário quer de verdade, não o que ele digitou
2. ROTEAR     [[routing]] → dev-Brain? mailerweb-brain? os dois?
3. CONTEXTO   menor conjunto que resolve — card → map → graph, nunca o repo inteiro
4. FERRAMENTA [[_toolbox]] → skill / agent / plugin por fase
5. EXECUTAR   menor diff possível, imitando o padrão que já existe no repo
6. VALIDAR    doctor / teste / qa-review antes de dizer "pronto"
7. DESTILAR   só o que muda comportamento futuro vira lesson/correction/ADR
```

## Passo 3 — contexto, em ordem

Nunca abrir repositório inteiro. Para qualquer projeto:

| Ordem | Arquivo | Responde |
|---|---|---|
| 1 | `projects/<slug>-proj.md` | stack, `repo_path`, peso de contexto, tamanho do grafo |
| 2 | `map/<slug>.md` | o que faz, decisões tomadas, armadilhas |
| 3 | `graph/<slug>-grafo.md` | estrutura real do código, god nodes, comunidades |
| 4 | arquivos reais | só os que os três primeiros apontaram |

Domínio MailerWeb entra por [[mailerweb-bridge]], nunca varrendo o monolito.

## Passo 7 — o que merece virar nota

O vault morre de duas mortes: virar cemitério de nota ou não registrar nada. O critério:

| Registrar | Não registrar |
|---|---|
| Erro que custou tempo e vai repetir → `know/lessons/` | "arrumamos o arquivo X" (o git já conta) |
| Vício que o padrão precisa corrigir → `know/corrections/` | passo a passo de tarefa única |
| Escolha com alternativa descartada → `decisions/` (ADR) | opinião sem consequência |
| Narrativa da sessão → `daily/` | o que só importava naquela conversa |

Regra curta: **se não muda uma decisão futura, não vira nota.**

## Precedência quando as camadas discordam

1. `know/` do dev-Brain — padrão de engenharia. Inviolável.
2. `CLAUDE.md` do projeto — regra local que não conflita com (1).
3. `mailerweb-brain` — domínio e localização. Nunca sobrepõe padrão.
4. `claude-mem` — memória de mecânica ("mexemos nesse arquivo"), nunca fonte de padrão.

Se o `mailerweb-brain` documenta um anti-padrão, o dev-Brain **marca para correção** — não copia o vício.

## Enforcement

Não é honra, é hook:

| Mecanismo | Onde | Obriga |
|---|---|---|
| `plan-toolbox-gate.js` | `~/.claude/hooks/` | seção `## Ferramentas` em todo plano, senão bloqueia o `ExitPlanMode` |
| `dev-brain-sync.js` | `~/.claude/hooks/` | regenera [[_toolbox]] a cada sessão — a lista nunca envelhece |
| `dev-brain-journal.js` | `~/.claude/hooks/` | destilação no fim da sessão |
| `scripts/doctor.py` | este vault | schema, links, cards e o read-only do mailerweb-brain |

Ver [[Home]] · [[routing]] · [[_toolbox]] · [[_principles]].
