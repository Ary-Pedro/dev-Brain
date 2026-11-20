---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[10-projecoes-vetoriais-grafo-cache|P9 — Prototipar projeções opcionais sem tocar a fonte da verdade]]"
id: cl-projection-go-no-go-20260929
title: Registrar decisão go/no-go, adoção ou adiamento
type: subtask
status: blocked
priority: medium
start: ""
due: ""
progress: 20
assignees:
  - "[[pedro cezar]]"
tags:
  - architecture
  - adr
  - release
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[10b-benchmark-vetorial-com-conhecimento-real|Benchmark vetorial com conhecimento real autorizado]]"
  - "[[10c-medicao-grafo-e-cache|Medir necessidade real de grafo e cache]]"
  - "[[01b-aplicar-migrations-e-ensaiar-rollback|Aplicar migrations aditivas e ensaiar backup/restore/rollback]]"
createdAt: 2026-09-29T13:47:00-03:00
updatedAt: 2026-10-02T15:27:00-03:00
---

# Registrar decisão go/no-go, adoção ou adiamento

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[10-projecoes-vetoriais-grafo-cache|P9 — Prototipar projeções opcionais sem tocar a fonte da verdade]]

## Critérios de aceite

- [ ] ADR informa problema real, alternativa sem tecnologia nova, corpus/queries, resultado/limitações, custo/licença/privacidade, operação, backup/retention e rollback.
- [ ] Adoção escolhe no máximo um índice vetorial principal; migração é aditiva, rebuild/expurgo/fallback testados e ownership operacional nomeado.
- [ ] Se limiar de ganho não for atingido, backend fica fora e plano registra critério para reabrir sem transformar ausência em pendência de produção.

## Gate e bloqueio — 2026-10-02

- Não há benchmark real autorizado nem corpus humano rotulado; critérios quantitativos de adoção não podem ser preenchidos sem inventar resultado. `10b` bloqueada por dependências `01b`/`03b`.
- Decisão provisória permitida pela arquitetura: manter FTS/PostgreSQL, nenhum serviço vetorial/grafo/cache em produção. ADR final continua bloqueado até satisfazer os critérios de `10b`; não há implementação pendente para produção.
