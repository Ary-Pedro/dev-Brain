---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[06-idempotencia-frescor-e-reavaliacao|P1/P2 — Fechar idempotência, retry e política de freshness]]"
id: cl-research-reevaluation-20260929
title: Provar reavaliação de lacuna após materialização
type: subtask
status: blocked
priority: high
start: ""
due: ""
progress: 10
assignees:
  - "[[pedro cezar]]"
tags:
  - jobs
  - idempotencia
  - freshness
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[03b-materializar-lote-real-com-evidencias|Materializar lote real autorizado com evidências]]"
  - "[[02b-busca-combinada-e-limites-de-descoberta|Validar busca combinada local + exploratória e limites]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T23:49:00-03:00
---

# Provar reavaliação de lacuna após materialização

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[06-idempotencia-frescor-e-reavaliacao|P1/P2 — Fechar idempotência, retry e política de freshness]]

## Resultado esperado

Percorrer research run real que recebe needs_discovery, volta após coleta autorizada e extração e recalcula status com novo conhecimento/evidência.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Query reavaliada aponta novos IDs/evidências e `as_of`; sem resultado permanece gap.
- [ ] Novo material não sobrescreve histórico ou simula fechamento.
- [ ] A API não pula aprovação de discovery/crawl.
- [ ] Alteração/retração invalida somente projeções do registro/revisão afetados; falha deixa watermark/lag observável, sem servir resultado obsoleto como atual.


## Tentativa e impedimento — 2026-10-01 23:49 -03:00

- Seguindo Todo → In-progress, consultei agregados somente-leitura da base atual do Collector: `entity=0`, `claim=0`, `claim_evidence=0`, `knowledge_evidence=0`; `knowledge_outbox=3150` e `knowledge_extraction_run=3154` não provam materialização factual. Reavaliação sem fatos.
- Sem fato/evidência novo não há query de lacuna que possa fechar e ser reavaliada sem simulação; a subtarefa depende do lote factual real 03b bloqueado.
- **Status blocked** com dependência em `cl-real-knowledge-batch-20260929`; sem seed/mock/falsa conclusão. Reabrir após persistir fato real rastreável, por revisão humana apropriada.
