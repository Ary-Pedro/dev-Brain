---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: cl-knowledge-pipeline-20260929
title: P1 — Provar pipeline real de documento para conhecimento auditável
type: task
status: blocked
priority: high
start: ""
due: ""
progress: 25
assignees:
  - "[[pedro cezar]]"
tags:
  - knowledge
  - dados
  - extracao
  - backlog-2026-09-29
subtaskIds:
  - "[[03a-reconciliar-extractor-worker-e-documentacao|Reconciliar estado de extractor, worker e documentação]]"
  - "[[03b-materializar-lote-real-com-evidencias|Materializar lote real autorizado com evidências]]"
  - "[[03c-revisao-humana-de-resolucao-de-entidades|Fechar revisão humana de resolução de entidades]]"
  - "[[decidir-semântica-de-atualização-temporal-de-claims|Decidir semântica de atualização temporal de claims]]"
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T11:52:00-03:00
---

# P1 — Provar pipeline real de documento para conhecimento auditável



## Resultado esperado

Resolver divergência de documentação entre tarefa histórica “pipeline automático documento→claim/evidência entregue” e PLANEJAMENTO, que registra RuleExtractor como único produtor e LLMExtractor fora de produção. Não presumir que código presente significa worker/configuração ativa.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

Project: [[megabrain-collector|megabrain-collector]]

## Subtasks
- [ ] [[03a-reconciliar-extractor-worker-e-documentacao|Reconciliar estado de extractor, worker e documentação]]
- [ ] [[03b-materializar-lote-real-com-evidencias|Materializar lote real autorizado com evidências]]
- [ ] [[03c-revisao-humana-de-resolucao-de-entidades|Fechar revisão humana de resolução de entidades]]
- [ ] [[03d-decidir-semantica-de-atualizacao-temporal|Decidir semântica de atualização temporal de claims]]

## Estado e impedimento — 2026-10-02

Parent movido backlog → todo → in-progress → blocked após revisar subtarefas. `03a` e `03c` done; `03b` continua bloqueada mesmo após prova live anterior: existem claims IoT com citação, porém as seis tentativas existentes e o runtime atual não sustentam Observation/Event/Assessment; `COLLECTOR_LLM_ENABLED` permanece desligado no runtime, não repetir chamada nem fabricar/seedar fatos. Critério de lote amplo e qualidade ainda não está comprovado. Seguir outra tarefa sem contornar o gate.
