---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[07-confiabilidade-custo-auditoria-e-documentacao|P1/P2 — Controlar custo, velocidade, código morto e documentação]]"
id: mb-cost-idempotency-20260929
title: Limitar custo, duplicação e fan-out de geração
type: subtask
status: done
priority: high
start: ""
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
  - "[[01c-custo-cotas-e-qualificacao-de-rotas|Exibir custo, cotas e qualificação real das rotas]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T10:50:00-03:00
---

# Limitar custo, duplicação e fan-out de geração

Project: [[MegaBrain|MegaBrain]]
Parent: [[07-confiabilidade-custo-auditoria-e-documentacao|P1/P2 — Controlar custo, velocidade, código morto e documentação]]

## Resultado esperado

Proteger usuários e credenciais caras contra criação/retry em massa. Definir limite por execução, operações idempotentes, confirmação por custo e comandos humanos explícitos.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Chaves idempotentes cobrem agrupamento/research/roteiro/media/render e repetição recupera execução existente.
- [x] Workflow de alto custo exibe rota, finalidade e teto antes do envio; sem teto confiável, exige autorização individual.
- [x] Nenhum worker/orquestrador publica nem inicia várias produções por inferência ou botão ambíguo.

## Execução parcial — 2026-09-30

- Workflow real limitado a uma execução ativa via PostgreSQL/Temporal, rota textual explícita e confirmação de custo total desconhecido. Auditoria de telemetria encontrou fanout oculto dentro de `script_gen.run`: uma autorização disparava múltiplas cadeias completas ao reprovar qualidade. Corrigido para rota explícita executar uma cadeia editorial com reparos bounded; outra rodada requer chamada humana explícita.
- Ainda faltam idempotência/limites para agrupamento, pesquisa, mídia e render; não concluir.

## Fechamento backend — 2026-10-01 (branch `agent/mb-reliability`, worktree megabrain-reliability)

Commits: `070cf22` (idempotência agrupamento/pesquisa), `582d22d` (rota escolhida nunca substituída), `69423f0` (cooldown físico em API/worker).

- **Agrupamento**: `collect_ideas` consulta materiais já agrupados por catálogo (`workers/megabrain/story/groups.py:188` `_catalog_group_ids`, uso em :610). Página já agrupada devolve as histórias existentes (`idempotent_replay`, :208-218) sem nova chamada paga; página parcial envia só materiais não agrupados; corrida entre requisições idênticas serializada por `pg_advisory_xact_lock` (:668-669), a perdedora devolve as histórias do vencedor e não duplica. Testes: `workers/megabrain/tests/test_story_group_workflow.py:655,676,715`.
- **Pesquisa (enrichment)**: `enrich_group` sob lock do grupo reaproveita pedido `candidates_ready` idêntico (:770-789, sem nova LLM/Collector) e recusa pedido idêntico `searching` há menos de 10 min (409). Testes: mesmo arquivo `:767,:779`.
- **Roteiro**: já idempotente. `pipeline_v2._get_or_create_script_shell` (`story/pipeline_v2.py:59`, uso :423) reusa shell inacabado e `_step_already_valid` (:108, uso :435) pula etapas válidas; coberto por `workers/tests/test_pipeline_v2_idempotency.py` (existente). Workflow: id determinístico `content-idea-{id}[-narrative]` + 1 produção ativa + try-lock (`api.py` start_content_workflow; `workers/tests/test_production_queue.py:118,142`).
- **Mídia/render**: já idempotentes por reuso de artefato válido (`media/assetgen_v2.py:171,311`) e workflow `render-script-{id}` (`api.py:4747,4825`, `WorkflowAlreadyStartedError` tratado). Não alterei; sem teste novo meu (evidência por leitura de código + testes existentes).
- **Rota/teto antes do envio**: API exige `llm_route` explícito (sem `default`) e `authorize_unknown_total_cost` (`api.py` `_validate_workflow_start_controls`); Studio bloqueia sem rota selecionada e sem consentimento de custo (`apps/studio/app/historias/page.tsx:475-486`). Agrupamento/pesquisa/reescrita exigem `max_estimated_cost_usd` ou `allow_unknown_cost` (`groups.validate_text_route_for_operation`).
- **Sem fan-out**: `/workflows/create-content/batch` retorna 410 (`api.py:5308`), `/scripts/{id}/render` síncrono retorna 410 (`api.py:3210-3219`), auto_approve/prepare_distribution retornam 422, router não troca rota escolhida (ver 07b).
- **Suíte**: `workers/tests` + `workers/megabrain/tests` = 765 passed, 54 skipped, 1 failed; ruff limpo.
- **Falha pré-existente (não minha)**: `workers/tests/test_reset_poc.py::test_cli_refuses_non_dry_run` falha também no baseline `8712aa4`.
- **Pendências/decisões do proprietário**: (a) UI de agrupamento/pesquisa não exibe `idempotent_replay` (frontend não tocado); (b) idempotência de mídia/render não exercitada em runtime; (c) enrichment idêntico em `searching` há mais de 10 min é tratado como abandonado (`ENRICHMENT_IN_FLIGHT_MINUTES`, ajustável); (d) sem header HTTP `Idempotency-Key`; a idempotência é por conteúdo/estado.

## Review final — 2026-10-01 (orquestrador)
- **Validado (orquestrador):** suíte de workers reexecutada com o env do Makefile (`PYTHONPATH=workers:. DATA_DIR BACKGROUNDS_DIR`): 765 passed / 54 skipped / 1 failed. A falha é `test_reset_poc::test_cli_refuses_non_dry_run` (códigos ANSI do Rich na saída do CLI; ocorre também no baseline `8712aa4`, não relacionada). Ruff limpo. Diff lido (`router.py`, `groups.py`, `api.py`, `script_gen.py`).
- Branch `agent/mb-reliability` mesclada (fast-forward) em `agent/backlog-loop`; nada foi para a árvore principal nem para `main`.
- **Defeito achado e corrigido na revisão:** o replay de `enrich_group` devolvia `items: []`, indistinguível de “busca sem candidatos”. Agora devolve `candidate_query_ids`, `candidate_material_ids` e `items_omitted=true` (sem nova chamada ao collector); teste ajustado (commit `806c6c7`).
- **Limites aceitos:** UI não exibe `idempotent_replay`/`items_omitted` (frontend fora de escopo; ver 05d); sem header `Idempotency-Key` (idempotência por conteúdo+estado); janela `ENRICHMENT_IN_FLIGHT_MINUTES=10`; roteiro/mídia/render idempotentes por leitura de código, não exercitados em runtime.
