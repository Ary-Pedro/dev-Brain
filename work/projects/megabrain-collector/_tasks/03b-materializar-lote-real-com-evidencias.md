---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-knowledge-pipeline-20260929"
id: "cl-real-knowledge-batch-20260929"
title: "Materializar lote real autorizado com evidências"
type: "subtask"
status: "blocked"
priority: "high"
start: "2026-09-30"
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["knowledge", "dados", "extracao", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-extractor-status-reconcile-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-30T23:35:00-03:00"
---

# Materializar lote real autorizado com evidências

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[03-materializacao-de-conhecimento-auditavel|P1 — Provar pipeline real de documento para conhecimento auditável]]

## Resultado esperado

Selecionar um pequeno lote de documentos autorizados já salvos; percorrer outbox, extração e query; revisar fatos efetivamente persistidos e rejeitados.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite
- [ ] Contrato único de extração cobre entity candidates, claims, observations, events, assessments e evidências; valida schema, limites, literalidade e localizador antes da persistência.
- [ ] Execução registra extractor/version/input/status/rejeição; reprocessamento por revision + extractor version é idempotente.
- [ ] Contrato único de extração cobre entity candidates, claims, observations, events, assessments e evidências; valida schema, limites, literalidade e localizador antes da persistência.
- [ ] Execução registra extractor/version/input/status/rejeição; reprocessamento por revision + extractor version é idempotente.

- [ ] Produz entidades/claims/observations/evidências reais que query retorna com `as_of`, fonte/revisão e gap.
- [ ] Trecho de evidência é literal/validado e não sustenta afirmação além do texto.
- [ ] Não há documentos gerados artificialmente, seed nem conteúdo coletado fora do fluxo Collector.

## Impedimento — 2026-09-30
Sem produtor real de candidatos: runtime usa só `RuleExtractor` (regex única) e `LLMExtractor` não tem client ligado (ver [[03a-reconciliar-extractor-worker-e-documentacao]]). Materializar lote real exige **decisão do proprietário**: (a) autorizar provedor/modelo/cota para LLMExtractor num lote pequeno, ou (b) ampliar regras determinísticas (cobertura baixa). Nenhum seed/mock será usado como substituto. Desbloqueia 01b, 03c, 04a, 10b.
