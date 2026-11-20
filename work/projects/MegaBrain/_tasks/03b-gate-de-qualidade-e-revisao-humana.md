---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[03-roteiro-completo-e-qualidade-editorial|P1 — Garantir roteiro completo, campo a campo, com aprovação humana]]"
id: mb-script-quality-review-20260929
title: Aprimorar gate literário e revisão humana
type: subtask
status: done
priority: high
start: ""
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - roteiro
  - qualidade
  - workflow
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[03a-contrato-de-roteiro-e-perfis|Definir contrato de roteiro e campos por perfil]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T17:20:00-03:00
---

# Aprimorar gate literário e revisão humana

Project: [[MegaBrain|MegaBrain]]
Parent: [[03-roteiro-completo-e-qualidade-editorial|P1 — Garantir roteiro completo, campo a campo, com aprovação humana]]

## Resultado esperado

Revisar critérios do quality gate para completude, causalidade, coerência, voz, ritmo, cenas executáveis e adequação ao perfil; expor pendências sem esconder texto final atrás de blocos técnicos.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Gate relaciona cada falha a campo/cena e sugere ação; não aprova campos ausentes com nota média.
- [x] Histórico preserva versões e registra pessoa/aprovação vinculada à versão atual.
- [x] Editar briefing, seleção ou direção invalida apenas gates/aprovações afetados e exige validação atual.

## Falha real do gate — 2026-09-30 22:10 -03:00

- Workflow real `content-idea-263-narrative` concluiu com script 14 e `quality_gate.passed=true` (11 checks), mas revisão editorial humana reprovou o resultado; `approval_status=gated`, sem aprovação nem produção.
- O roteiro termina com João **decidindo** trabalhar para recuperar a confiança, sem ação verificável de reparação nem consequência/recuperação mostrada. O `outline.cliffhanger` já afirma recuperação da confiança: contradição entre planejamento e cenas. `hook` e `cta` são genéricos.
- Em seis cenas, `scene_spec.universe=null`, `visible_characters=[]` e `character=null`, embora as instruções visuais descrevam João; o universo associado à história não foi materializado no contrato das cenas. Gate atual confunde preenchimento estrutural/indicadores lexicais com conclusão causal e executabilidade visual.
- Causa no código: `_has_problem_and_payoff` aceita `decide`, `escolhe`, `continua` e `aprende` como payoff; `_concrete_hook` exige apenas quatro palavras; validação de elenco só roda com `spec.universe`, mas o vínculo da ideia (`universe_id=40`) não entrou no roteiro 14 (`universe_id=null`).
- Próximo gate: rejeitar payoff apenas prometido; verificar coerência do último beat com conclusão e gancho; validar personagens visíveis e universo em cenas conforme perfil. Testar em roteiro real e regressões antes de mover para `in-review`.

## Correções e nova auditoria real — 2026-09-30 22:40 -03:00

- Gate passou a rejeitar intenção sem consequência no último beat, hook/CTA genéricos, resumos vagos sem ação filmável, personagem citado no prompt mas ausente do frame e divergência entre universo da ideia, outline, render_spec e scene_spec. Elenco episódico não é tratado como elenco recorrente aprovado.
- Roteiro 14 reavaliado pela API real após rebuild: `passed=false` por gancho, CTA, payoff, universo e personagem. Roteiro 15 também reavaliado: `passed=false` por resumo genérico e personagem ausente. Nenhum foi aprovado/renderizado.
- Ponte `outline.episode_bible -> render_spec.episode_bible` e universo atribuído -> prompt/cenas implementada; gate pré-persistência compara texto literal também em plano/premissa. Regressões e suíte MegaBrain: 763 passed, 54 skipped; Ruff/diff check verdes. Ainda falta um roteiro que passe revisão humana real, critérios por cena com sugestão e invalidação seletiva de edição; manter `in-progress`.

## Evidência — 2026-10-01 (branch agent/mb-editorial, commits 9f82b7c, 4a69c83)

- Critério 1: novo check `contrato_completo` (`quality_gate.py:613`) usa `missing_fields` do contrato 03a; qualquer campo/cena vazio reprova, sem nota média. `failure_details` (`quality_gate.py:503`, mapa `CHECK_FIELD_ACTIONS` `:470`) devolve em `quality_gate.failures[]` `{check, field, scene_no, scope, reason, action}`; faltas do contrato apontam a cena. Checks globais trazem `scene_no=null` (não inventam cena); check desconhecido nunca é omitido. Testes `workers/tests/test_quality_gate_failures.py::test_missing_scene_field_fails_with_scene_and_action_no_average`, `test_failure_details_lists_unknown_check_and_script_scope`.
- Critério 2: versões preservadas por `POST /scripts/{id}/revisions` (`api.py` ~2780, `supersedes_script_id`/`revision_no`; revisão nasce sem aprovação). Pessoa/instante: colunas `scripts.approved_by/approved_at` (migração `db/migrations/20260930_01_script_approval_provenance.sql`, `schema.py` ALTER, `db/init/02-schema.sql`), gravadas em `approve_for_render(script_id, approved_by)` (`quality_gate.py:818`) e recebidas via `PATCH /scripts/{id}` campo `approved_by` (`api.py:225,2660,2753`). Zeradas ao editar história (`api.py:2772`), ao trocar persona/direção (`api.py:3009,3143,3197`) e quando o gate reprova uma versão aprovada (CASE em `quality_gate.run`). Testes `test_approve_records_person_and_clears_blank`, `test_gate_clears_approver_when_approval_is_lost`, `test_api_patch_forwards_approver_and_story_edit_revokes_it`.
- Critério 3: invalidação é por script e por classe de campo: editar hook/body/cta/beats/outline/premise/scene_spec zera gate+aprovação desse script; caption/hashtags/notas não (`test_non_story_edit_keeps_gate_and_approval`); direção de produção e persona zeram só o script; editar briefing com roteiros existentes cria nova ideia (revisão) e preserva os scripts antigos (`api.py:2495-2505`); reclassificar taxonomia/projeto não invalida (`api.py:2573`). Exige novo `quality-gate` antes de aprovar (`approve_for_render` rejeita gate vazio).
- Suíte: 786 passed, 54 skipped, 1 failed pré-existente (`test_reset_poc.py::test_cli_refuses_non_dry_run`). Ruff verde.
- Pendências para o proprietário: (a) `approved_by` é opcional e informado pelo cliente (API sem autenticação de usuário): decidir se vira obrigatório/derivado de login; (b) migração `20260930_01` precisa ser aplicada em runtime (não executada aqui); (c) a UI (Appsmith/Studio) ainda não consome `quality_gate.failures`/`approved_by`; (d) o texto "Ainda falta um roteiro aprovado por humano" continua na 03c, fora deste escopo; (e) `workers/tests/test_quality_gate_real_script.py` citado no briefing não existe neste worktree; a cobertura real do script 14/15 não foi reproduzida aqui (sem DB/rede).
- Progresso 90%: o restante é validação em runtime com provedor real e revisão humana (03c).

## Review final — 2026-10-01 (orquestrador)
- **Validado (orquestrador):** branch `agent/mb-editorial` mesclada em `agent/backlog-loop`; suíte de workers com o env do Makefile: **793 passed / 54 skipped / 1 failed** (`test_reset_poc::test_cli_refuses_non_dry_run`, ANSI, também no baseline). Ruff limpo.
- **Regressão achada na integração e corrigida:** o teste `test_quality_gate_real_script.py` do Codex ficara **sem rastreio** e fora das branches; ao commitá-lo, `test_expired_circuit_is_available_for_router_probe` falhou porque o gate da 07b exigia `route.id`. O gate agora usa `getattr(route, "id", None)` (commit na `agent/backlog-loop`). Também corrigido um erro meu: o commit-base do MegaBrain omitira esse teste e `docs/ai-provider-inventory-2026-09-29.md`; agora estão versionados.
- **Migration** `db/migrations/20260930_01_script_approval_provenance.sql` lida: só `ADD COLUMN IF NOT EXISTS approved_by/approved_at` (aditiva, idempotente, sem reescrita). **Não aplicada em runtime**: rodar `make migrate` no release.
- **Ressalva aceita:** `approved_by` é texto informado pelo cliente (a API não tem login). O critério “registra pessoa” vale como rastro editorial, não como identidade autenticada — decisão do proprietário se deve virar obrigatório/derivado de autenticação. UI ainda não exibe `quality_gate.failures` nem `approved_by` (frontend, ver 05d).
- Scripts reais 14/15 não foram reavaliados (exigem DB/rede/provedor); isso pertence à 03c.
