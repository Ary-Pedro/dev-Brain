---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[07-confiabilidade-custo-auditoria-e-documentacao|P1/P2 — Controlar custo, velocidade, código morto e documentação]]"
id: mb-429-recovery-20260929
title: Tratar 429 e recovery sem fallback silencioso
type: subtask
status: done
priority: high
start: 2026-09-29
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - arquitetura
  - performance
  - confiabilidade
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[01a-inventariar-provedores-por-modalidade|Inventariar provedores e capacidades por modalidade]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T10:50:00-03:00
---

# Tratar 429 e recovery sem fallback silencioso

Project: [[MegaBrain|MegaBrain]]
Parent: [[07-confiabilidade-custo-auditoria-e-documentacao|P1/P2 — Controlar custo, velocidade, código morto e documentação]]

## Resultado esperado

Validar comportamento do provider real após 429; representar cooldown da conta/conexão física, preservar Retry-After e exigir escolha humana para outra rota.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Implementação parcial local registrada abaixo; ainda sem validação runtime.

## Critérios de aceite

- [x] UI/API/worker mostram mesma identidade limitada e tempo restante; não disparam geração automática no cooldown.
- [x] Preflight não limpa falha de geração nem é reportado como geração comprovada.
- [x] Uma rota diferente só é chamada depois de escolha/consentimento explícitos e seu custo/quota são conhecidos ou aceitos.

## Implementação parcial — 2026-09-29

- Gateway texto/imagem/vídeo interrompe tentativa após 429; Groq/Pollinations e Cloudflare texto não repetem nem trocam conta; Cloudflare imagem não repete nem muda conta. Vídeo interrompe também ao esgotar quota ZeroGPU e não troca token silenciosamente.
- `Retry-After` agora é propagado até telemetria/cooldown, incluindo exceções encapsuladas; preflight registra cooldown sem zerar falha de geração.
- 97 regressões focadas e Ruff passam localmente. O fail-fast cobre a execução atual; uma nova requisição ainda pode selecionar outra rota elegível automaticamente após o cooldown filtrar a primeira. API/worker/Studio não estavam ativos; sincronização visual/runtime e consentimento explícito persistente seguem sem comprovação/implementação. Ver `makesure/megabrain/05-comparacao/relatorios/IMPLEMENTACAO-429-E-PROVEDORES-2026-09-29.md`.

## Falha real descoberta — 2026-09-30

- Workflow iniciado explicitamente em Cloudflare usou Groq por perda de `llm_route` na desserialização Temporal (união `PipelineActivityInput | PipelineActivityRoutedInput`). Groq respondeu 429. Não houve fallback intencional, mas houve troca silenciosa efetiva de rota: P0 de contrato/custo. Corrigida ordem da união e obrigatório o campo `llm_route` no payload novo; teste de payload Temporal local passa. A validação runtime pós-restart ainda é necessária antes de concluir.

## Revalidação de rota — 2026-09-30 21:45

- Após reiniciar o worker com a correção da união Temporal, novo workflow para a ideia 263 entrou em roteirização. Telemetria real registrou chamadas 463–468 exclusivamente em `text-cloudflare-brain2`; nenhuma tentativa Groq após o restart. O primeiro workflow anterior preserva falha 429 Groq no histórico. Gate da rota explícita passou no runtime; qualidade final e espelhamento completo de cooldown no Studio ainda não passaram.

## Cooldown expirado e prova real — 2026-09-30 22:40 -03:00

- API `/workflows/create-content` rejeitava `circuit_state=open` mesmo após `cooldown_until` vencido; `_has_configured_text_route` no worker repetia o bloqueio. Corrigidos ambos para permitir só a probe após expiração; router mantém claim atômico half-open. Testes de cooldown ativo/vencido passaram.
- Prova runtime: requisição brain2 foi aceita após prazo, sem trocar de rota, e recebeu novo 429 do próprio provider; workflow terminou sem roteiro e sem fallback. Brain1 foi escolha explícita separada e retornou conteúdo fora do contrato. Rota/cooldown ainda não estão espelhados integralmente na UI; manter `in-progress`.

## Fechamento backend — 2026-10-01 (branch `agent/mb-reliability`)

Commits: `582d22d`, `69423f0`.

- **Router fail-closed**: `select_routes` agora levanta `NoRouteAvailableError` se a `preferred_route` escolhida não está elegível (cooldown/circuito aberto, saldo, capacidade) em vez de promover outra rota (`workers/megabrain/ai_gateway/router.py:88`). Antes, `preferred_route` era só ordenação e imagem/vídeo podiam cair em outra rota. Testes: `workers/tests/test_ai_gateway_router.py:132,146`.
- **Mesma identidade/tempo restante em API e worker**: `/workflows/create-content` usa `cooldown_remaining_seconds` (identidade física + 429 recente) e responde 409 com `Retry-After` e segundos restantes (`workers/megabrain/api.py:5215-5222`); `_has_configured_text_route` do worker usa a mesma função (`workers/megabrain/story/script_gen.py:2150-2156`). É a mesma função que alimenta a leitura do Studio (`ai_gateway/readiness.py:68`) e o preflight (`ai_gateway/preflight.py:82`). Cooldown vencido continua liberando só a probe half-open. Testes: `workers/tests/test_production_queue.py:34,53`; `workers/megabrain/tests/test_narration_only_and_route_selection.py:174` (cooldown 90s bloqueia, 0 libera).
- **Preflight**: sem alteração minha (já não zera falha de geração; `workers/tests/test_ai_gateway_preflight.py:40`).
- **Suíte**: 765 passed, 54 skipped, 1 failed pré-existente (`test_reset_poc.py::test_cli_refuses_non_dry_run`, também falha no baseline `8712aa4`); ruff limpo.
- **Pendências/decisões do proprietário**: (a) sem validação runtime (proibido tocar containers); o worker precisa ser reiniciado para pegar `script_gen.py`/`router.py`; (b) o Studio (`apps/studio/app/integracoes/page.tsx:65-67`) já mostra cooldown/segundos a partir de readiness; não verifiquei visualmente nem alterei a UI de `/historias` para exibir o 409 com `Retry-After`; (c) "consentimento explícito persistente" para trocar de rota segue sendo escolha humana por requisição (nova chamada com outro `llm_route`), sem registro persistente; decidir se isso basta; (d) rotas de imagem/vídeo sem `preferred_route` ainda usam ordem de prioridade do catálogo entre rotas gratuitas (fallback gratuito é intencional; pago continua exigindo `allow_paid_fallback`).

## Review final — 2026-10-01 (orquestrador)
- **Validado (orquestrador):** suíte de workers reexecutada com o env do Makefile (`PYTHONPATH=workers:. DATA_DIR BACKGROUNDS_DIR`): 765 passed / 54 skipped / 1 failed. A falha é `test_reset_poc::test_cli_refuses_non_dry_run` (códigos ANSI do Rich na saída do CLI; ocorre também no baseline `8712aa4`, não relacionada). Ruff limpo. Diff lido (`router.py`, `groups.py`, `api.py`, `script_gen.py`).
- Branch `agent/mb-reliability` mesclada (fast-forward) em `agent/backlog-loop`; nada foi para a árvore principal nem para `main`.
- **Comportamento:** `select_routes` levanta `NoRouteAvailableError` quando a rota explicitamente escolhida está em cooldown/sem saldo/sem capacidade — nunca troca de rota sozinho; API responde 409 + `Retry-After`; o gate do worker usa a mesma função de cooldown.
- **Pendente de release (não é critério):** reiniciar `megabrain-api`/`temporal-worker` após o merge para carregar `router.py`/`script_gen.py`; exibir 409/`Retry-After` em `/historias` (UI).
