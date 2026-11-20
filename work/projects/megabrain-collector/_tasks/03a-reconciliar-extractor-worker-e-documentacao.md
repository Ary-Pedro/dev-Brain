---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[p1-—-provar-pipeline-real-de-documento-para-conhecimento-aud|P1 — Provar pipeline real de documento para conhecimento auditável]]"
id: cl-extractor-status-reconcile-20260929
title: Reconciliar estado de extractor, worker e documentação
type: subtask
status: done
priority: high
start: 2026-09-30
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - knowledge
  - dados
  - extracao
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[01a-levantar-runtime-e-banco-atuais|Levantar runtime e banco reais em modo seguro]]"
  - "[[01b-aplicar-migrations-e-ensaiar-rollback|Aplicar migrations aditivas e ensaiar backup/restore/rollback]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T02:10:00-03:00
---

# Reconciliar estado de extractor, worker e documentação

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[03-materializacao-de-conhecimento-auditavel|P1 — Provar pipeline real de documento para conhecimento auditável]]

## Resultado esperado

Inspecionar código/config/runtime para estabelecer qual extractor é instanciado, se outbox é consumida, se LLMExtractor existe apenas como código e quais docs/tarefas são snapshots antigos.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Achado identifica classes/entrypoints ativos, config usada no runtime, fila e persistência observáveis.
- [x] Bloco B e planejamento deixam de se contradizer sem marcar tarefa histórica como se fosse prova de funcionamento atual.
- [x] Nenhuma chamada LLM é habilitada nem novo custo é criado durante esta reconciliação.

## Achado — 2026-09-30 (worktree `agent/backlog-loop`, somente leitura de código)

- **Entrypoint ativo:** `collector/api.py` `knowledge_loop` (4 workers asyncio no lifespan, só se `storage.configured()`) → `knowledge_outbox.claim` → `knowledge_extraction.extract_and_persist(document_id, revision_id)` **sem argumento `extractor`** → `finish`. Outbox é consumida.
- **Extractor instanciado em runtime:** `RuleExtractor` (default de `extract_and_persist`). Regex única em PT-BR (`A empresa X anunciou que o Projeto Y está previsto para …`): em texto real devolve `[]`, e a run é gravada `completed` com `persisted=0`. Isso explica 3.150 execuções/outbox `completed` com `claim`/`claim_evidence`/`knowledge_evidence` vazias — **conclusão limpa de run não prova conhecimento**.
- **LLMExtractor:** existe só como código (`client=None` → `RuntimeError`); nenhum ponto do código o instancia nem injeta client; `COLLECTOR_LLM_MODEL` só é lido no construtor. Nada o liga ao runtime.
- **Contradição de docs:** nota do Bloco B marca `[x] LLMExtractor real` e “pipeline automático documento → claim” como entregue; `PLANEJAMENTO.md` (l.37/46) diz que o LLM não está ligado e `RuleExtractor` é o único produtor. Corrigido: Bloco B recebeu aviso de que o entregue é infraestrutura/idempotência/validação, não materialização real.
- **Sem LLM/custo:** nenhuma chamada LLM habilitada, nenhuma execução alterada.
- **Próximo (03b):** precisa de produtor real de candidatos (extractor com contrato fechado + client configurado sob autorização/cota) ou lote pequeno autorizado; decisão de custo/provedor é do proprietário.

## Review final — 2026-10-01 (orquestrador)
Achado reconferido no código (`api.py` knowledge_loop → `process_revision`; antes `extract_and_persist` sem extractor). Docs coerentes: PLANEJAMENTO e README descrevem o LLM como opt-in com fallback de regras; Bloco B tem ressalva. Nenhuma chamada LLM feita.
