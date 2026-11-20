---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[03-roteiro-completo-e-qualidade-editorial|P1 — Garantir roteiro completo, campo a campo, com aprovação humana]]"
id: mb-script-contract-20260929
title: Definir contrato de roteiro e campos por perfil
type: subtask
status: done
priority: high
start: 2026-10-01T11:00:00-03:00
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
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T17:20:00-03:00
---

# Definir contrato de roteiro e campos por perfil

Project: [[MegaBrain|MegaBrain]]
Parent: [[03-roteiro-completo-e-qualidade-editorial|P1 — Garantir roteiro completo, campo a campo, com aprovação humana]]

## Resultado esperado

Consolidar briefing, premissa/sinopse, projeto/universo/regras quando necessário, conflito/arco, cenas, ações visuais, fala/narração e conclusão; tratar personagem, música e elenco como condicionais.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Schema documenta obrigatório, opcional e condicional com exemplos de perfis distintos.
- [x] Roteiro narrado sem personagem continua exigindo arco, cenas e progressão visual/auditiva.
- [x] Referência do Collector nunca vira cânone automaticamente nem campo final de crédito/cópia.

## Evidência — 2026-10-01 (branch agent/mb-editorial, commits d2b217f, 9f82b7c)

- Contrato derivado do perfil, sem lista por formato: `workers/megabrain/story/script_contract.py:45` (`script_contract`), `:136` (`missing_fields`), `:203` (`reference_violations`). Documento com tabela e exemplos: `docs/script-contract.md` (mini_plot_twist narrado sem personagem, historias per_episode, novela_das_frutas recurring, generic_video).
- Critério 1: níveis required/conditional/optional/forbidden; personagens `forbidden` com `cast_mode=none`, `conditional` em per_episode/recurring, música sempre `optional`. Testes `workers/tests/test_script_contract.py::test_profiles_differ_on_conditional_fields`, `test_core_fields_required_in_every_profile` (5 perfis).
- Critério 2: roteiro narrado sem personagem exige arco (`arc_step` = passos do perfil), `scene_count` cenas, ação/prompt visual por cena e cena que não repete a anterior, e conclusão na última cena; narração com personagem/falante em perfil `none`/`narration_only` vira lacuna. Testes `test_narrated_script_without_character_is_complete`, `test_narrated_script_still_requires_arc_scenes_and_visual_progress`, `test_no_cast_profile_rejects_character_and_speech`.
- Critério 3: referência do Collector é contexto: prompt (`radar/story_research.py:307`), saneamento de chaves source/citation/reference/credit antes de persistir (`script_gen.py:728`, tokens em `script_contract.py:24`), detecção de chave e janela literal de 10 palavras (`reference_violations`). Elenco/universo de episódio não é canon recorrente (`premise.py:42`; contrato `elenco_aprovado`). Testes `test_reference_keys_are_flagged_and_stripped`, `test_literal_collector_copy_is_violation`.
- Suíte: `pytest workers/tests workers/megabrain/tests` = 786 passed, 54 skipped, 1 failed (pré-existente `test_reset_poc.py::test_cli_refuses_non_dry_run`, ANSI). Ruff verde nos arquivos novos. Sem rede/LLM/DB reais.
- Limite: o contrato valida presença/forma; qualidade literária segue no gate (03b). Música não tem campo de roteiro hoje (apenas `render_spec`/`/production`).

## Review final — 2026-10-01 (orquestrador)
- **Validado (orquestrador):** branch `agent/mb-editorial` mesclada em `agent/backlog-loop`; suíte de workers com o env do Makefile: **793 passed / 54 skipped / 1 failed** (`test_reset_poc::test_cli_refuses_non_dry_run`, ANSI, também no baseline). Ruff limpo.
- **Regressão achada na integração e corrigida:** o teste `test_quality_gate_real_script.py` do Codex ficara **sem rastreio** e fora das branches; ao commitá-lo, `test_expired_circuit_is_available_for_router_probe` falhou porque o gate da 07b exigia `route.id`. O gate agora usa `getattr(route, "id", None)` (commit na `agent/backlog-loop`). Também corrigido um erro meu: o commit-base do MegaBrain omitira esse teste e `docs/ai-provider-inventory-2026-09-29.md`; agora estão versionados.
- Contrato (`story/script_contract.py`) deriva obrigatório/condicional/opcional/proibido do perfil; referências do Collector: detecção de chave de fonte e cópia literal de 10 palavras. 14 testes + doc `docs/script-contract.md`.
