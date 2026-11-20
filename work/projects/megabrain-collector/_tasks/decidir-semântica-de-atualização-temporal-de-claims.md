---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[p1-—-provar-pipeline-real-de-documento-para-conhecimento-aud|P1 — Provar pipeline real de documento para conhecimento auditável]]"
id: cl-relation-semantics-20260929
title: Decidir semântica de atualização temporal de claims
type: subtask
status: blocked
priority: medium
start: ""
due: ""
progress: 20
assignees:
  - "[[pedro cezar]]"
tags:
  - knowledge
  - dados
  - extracao
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[03b-materializar-lote-real-com-evidencias|Materializar lote real autorizado com evidências]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T15:32:00-03:00
---

# Decidir semântica de atualização temporal de claims




## Resultado esperado

Validar com dados reais o vocabulário completo (`supports`, `challenges`, `updates`, `corrects`, `supersedes`, `not_comparable`, `part_of`, `caused_by`), justificativa e compatibilidade de tipo. Fechar timeline por tempo observado/publicado sem apagar incerteza ou conflito; manter variantes de produto, moeda/unidade/condição/loja-vendedor/`observed_at` separadas. Não inferir relação apenas por similaridade.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Exemplos reais demonstram tipos compatíveis/incompatíveis, previsão inicial→atualização e conflito preservado na timeline.
- [ ] Não se criam relações com nome, embedding ou proximidade isolados; cada aresta tem justificativa auditável.
- [ ] Valores comparáveis preservam unidade, variante, condição, loja/vendedor e instante observado.
- [ ] Mudança de schema, se necessária, tem migration aditiva, rollback e compatibilidade provados.

Parent: [[p1-—-provar-pipeline-real-de-documento-para-conhecimento-aud|P1 — Provar pipeline real de documento para conhecimento auditável]]
## Gate e bloqueio factual — 2026-10-02

- Dependência `03b` foi conferida e continua bloqueada. O banco real tem apenas duas claims apoiadas por evidência sobre IoT; não contém Observation/Event/Assessment nem revisões temporais comparáveis.
- Sem dados reais de previsão→atualização, conflito ou valores com unidade/condição, não há exemplos válidos para confirmar relações temporais. Não criar arestas, dados sintéticos ou migrations para preencher a lacuna.
- Retomar depois de lote real elegível e rotulado; neste estado, alterar semântica seria especulativo.
