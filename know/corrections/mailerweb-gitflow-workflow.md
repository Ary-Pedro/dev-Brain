---
type: correction
scope: mailerweb
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: human
status: active
confidence: high
last_verified: 2026-07-13
token_policy: full
tags: [know, corrections, mailerweb, git, gitflow, tdd]
aliases: [mailerweb-gitflow, guia-dos-sabios-engenheiros]
---

# MailerWeb — GitFlow, TDD e fluxo de MR (refina o universal)

- **Onde:** todos os repos `mailerweb.panel.v2` / `mailerweb-portal` (GitLab).
- **Refina:** [[git-commits]] (universal) — MailerWeb tem branches e destino de MR mais
  estritos que o padrão genérico.
- **Origem:** guia interno da equipe ("guia do sábio engenheiro", GitLab wiki), colado pelo
  Pedro após uma sessão onde eu (IA) tratei a resolução de conflito de merge como se pudesse
  evitar trazer o histórico de `staging` E ao mesmo tempo zerar o conflito na MR — as duas
  coisas juntas são impossíveis quando o `target_branch` da MR é `staging` (ver [[mailerweb-gitflow-workflow]]
  seção "Resolução de conflito" abaixo). Registro aqui para não repetir a confusão.

## Branches principais

- `main` — sempre estável, produção.
- `pre-prod` — intermediária, acumula a sprint antes de produção.
- `staging` — centraliza features novas antes de subir pra produção. **É o destino real de MR de feature**, não `main`.

## Branches auxiliares — nomenclatura

- Feature: `feature/<id_issue>-<descrição-curta>` (ex.: `feature/123-login-usuario`).
- Hotfix: `hotfix/<versao>-<descrição-curta>` (ex.: `hotfix/1.2.1-corrigir-login`).
- Alternativa por sprint (guia legado, ainda referenciado): `feature/W<semana>` (ex.: `feature/W3`, `bugfix/W5-fix-login-issue`).

## Fluxo de MR (GitFlow MailerWeb)

| Ação | Origem | Destino |
|------|--------|---------|
| Feature pronta | `feature/*` | `staging` |
| Validado em QA | `feature/*` | `pre-prod` |
| Deploy produção | `pre-prod` | `main` |

- Sempre confira o `target_branch` real da MR via API do GitLab antes de assumir — **não
  deduza pelo nome da branch local**. Numa sessão real, uma branch `feat/*` tinha MR aberta
  contra `staging`, não `main`; só descobri consultando a API.
- Apague a branch após o merge.

## Resolução de conflito — a armadilha das duas exigências conflitantes

Se o pedido for "resolve os pontos de conflito, mas evita trazer todo o histórico da branch
alvo" **e** "a MR não pode mais acusar conflito": essas duas coisas **só coexistem se você
não checar o status real da MR**. `has_conflicts` do GitLab é calculado tentando um merge
3-way de verdade entre as duas branches — se você só ajusta o conteúdo sem commitar um merge
real (cherry-pick pontual, sem trazer o outro lado), o conflito **volta** na próxima
verificação, porque o texto das duas branches continua divergente.

- Cherry-pick pontual (sem merge commit) resolve o *conteúdo* mas **não** limpa
  `has_conflicts` na API — é bom para investigar/isolar mudança, ruim como entrega final se a
  MR precisa ficar `can_be_merged`.
- Se o objetivo final é MR sem conflito, faça o **merge de verdade** (`git merge <target>`),
  resolvendo os conflitos reais no merge commit — isso inevitavelmente traz o histórico do
  destino. Não tem meio-termo.
- Ao decidir, deixe claro pro humano qual dos dois efeitos ele quer *antes* de escolher —
  são caminhos technicamente incompatíveis, não uma questão de capricho de implementação.
- Depois de um merge real envolvendo muitos arquivos, **hunks não-conflitantes do lado
  externo entram silenciosamente** (git 3-way merge não marca conflito quando os hunks não
  se sobrepõem textualmente) — isso pode trazer dependências que um arquivo "resolvido"
  point-in-time não tinha (ex.: uma função nova chamando um serviço que só existe no lado
  externo). Rode a suite completa após qualquer resolução de conflito antes de considerar
  fechado, não só os arquivos que você tocou.

## TDD — obrigatório, não opcional

- Red → Green → Refactor. Todo bug corrigido leva teste que reproduz o problema *antes* do fix.
- Toda feature leva teste automatizado; MR sem teste pode ser recusada no code review.
- Cobertura deve ser mantida ou aumentada (gate real: `pyproject.toml fail_under = 70` + **85%
  no módulo tocado**, ver `mailerweb.panel.v2/CLAUDE.md` AGENTS §1.1).

## Docstrings

Já coberto em detalhe por [[mailerweb-docstrings]] (refina [[docstrings]]) — não duplicar aqui.
Resumo da ordem: resumo em 3ª pessoa → corpo (se lógica não-trivial) → `Args` → `Returns` →
`Yields` (se generator) → `Note` (obrigatório se captura exceção internamente).

## Commits semânticos

Já coberto por [[git-commits]] (Conventional Commits). MailerWeb especificamente: mensagem em
**português**, comentário de código em **inglês** (ver [[feedback_code_comments_english]] no
memory do projeto). Sem trailer `Co-Authored-By`.

## Sobre o guia genérico de "Boas Práticas Python" (PEP8/black/flake8/pylint)

Um segundo documento colado junto recomendava `flake8`/`pylint` como linters. **Não reflete a
ferramenta real do repo**: `mailerweb.panel.v2` usa `ruff` (lint + import sort) + `mypy`
(typing) + `black` implícito via `ruff format`, não flake8/pylint — ver
`mailerweb.panel.v2/CLAUDE.md` seção "Lint / typing / architecture". Não adotar o texto
genérico ao pé da letra; ferramenta de verdade é `ruff check .` / `mypy apps` / `lint-imports`
(este último só documentado, não está no `.gitlab-ci.yml` — descoberto ao investigar por que
`lint-imports` reportava violação que já existia em `origin/staging` sozinha).

## Status

Ativo. Vício a evitar: tratar "zera conflito na MR" e "não traz histórico externo" como
compatíveis sem checar o `target_branch`/`has_conflicts` reais primeiro.
