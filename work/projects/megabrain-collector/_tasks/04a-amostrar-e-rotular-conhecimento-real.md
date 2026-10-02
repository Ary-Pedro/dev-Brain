---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-data-quality-20260929"
id: "cl-human-quality-sample-20260929"
title: "Amostrar e rotular conhecimento real"
type: "subtask"
status: "blocked"
priority: "high"
start: ""
due: ""
progress: 10
assignees: ["[[pedro cezar]]"]
tags: ["quality", "data", "freshness", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-real-knowledge-batch-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-10-01T23:49:00-03:00"
---

# Amostrar e rotular conhecimento real

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[04-qualidade-e-medicao-de-dados-reais|P1/P2 — Medir qualidade, frescor e cobertura do conhecimento real]]

## Resultado esperado

Criar lote amostral autorizado, diverso e revisado por humano; avaliar evidência, atribuição, extração/rejeição, truncamento e identidade.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Amostra registra critério de seleção, quantidade/grão, avaliadores e divergências.
- [ ] Métricas separam precisão de claim, validade de evidência, duplicata, truncamento e cobertura.
- [ ] Não se usa fixture ou número de candidatos como proxy de acurácia.


## Tentativa e impedimento — 2026-10-01 23:49 -03:00

- Seguindo Todo → In-progress, consultei agregados somente-leitura da base atual do Collector: `entity=0`, `claim=0`, `claim_evidence=0`, `knowledge_evidence=0`; `knowledge_outbox=3150` e `knowledge_extraction_run=3154` não provam materialização factual. Amostragem sem fatos.
- Sem claims/evidências reais, não existe amostra humana válida; usar fixtures/contagem de candidatos violaria critério explícito.
- **Status blocked** com dependência em `cl-real-knowledge-batch-20260929`; sem seed/mock/falsa conclusão. Reabrir após persistir fato real rastreável, por revisão humana apropriada.
