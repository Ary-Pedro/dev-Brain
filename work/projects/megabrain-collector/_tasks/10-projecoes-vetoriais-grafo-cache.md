---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: cl-optional-projections-p9-20260929
title: P9 — Prototipar projeções opcionais sem tocar a fonte da verdade
type: task
status: blocked
priority: medium
start: ""
due: ""
progress: 40
assignees:
  - "[[pedro cezar]]"
tags:
  - architecture
  - vector-search
  - graph
  - cache
  - backlog-2026-09-29
subtaskIds:
  - "[[10a-contrato-de-projecoes-e-selecao-vetorial|Definir contrato, ciclo de vida e opções do protótipo]]"
  - "[[10b-benchmark-vetorial-com-conhecimento-real|Benchmark vetorial com conhecimento real autorizado]]"
  - "[[10c-medicao-grafo-e-cache|Medir necessidade real de grafo e cache]]"
  - "[[10d-decisao-de-adocao-de-projecoes|Registrar decisão go/no-go, adoção ou adiamento]]"
dependencies: []
createdAt: 2026-09-29T13:47:00-03:00
updatedAt: 2026-10-02T15:27:00-03:00
---

# P9 — Prototipar projeções opcionais sem tocar a fonte da verdade

Project: [[megabrain-collector|megabrain-collector]]

## Resultado esperado

Provar com dados autorizados e uso real se busca vetorial, grafo ou cache melhora o Collector. PostgreSQL continua canônico; toda projeção pode ser desligada, reconstruída e removida sem perda de conhecimento. P9 não é bloqueio de produção se nenhuma necessidade for medida.

## Estado

- [x] Desenho técnico P9 em Makesure: `raspagem/06-prototipos/P9-PROJECOES-VETORIAIS-GRAFO-CACHE.md`.
- [ ] Banco e benchmark: abertos, condicionados ao gate P0–P8 e dados reais rotulados.
- [ ] Provedor vetorial: nenhum selecionado ou instalado.

## Subtasks

- [x] [[10a-contrato-de-projecoes-e-selecao-vetorial|Definir contrato, ciclo de vida e opções do protótipo]]
- [ ] [[10b-benchmark-vetorial-com-conhecimento-real|Benchmark vetorial com conhecimento real autorizado]]
- [x] [[10c-medicao-grafo-e-cache|Medir necessidade real de grafo e cache]]
- [ ] [[10d-decisao-de-adocao-de-projecoes|Registrar decisão go/no-go, adoção ou adiamento]] — bloqueado por 10b/01b/03b: corpus real autorizado e rotulado ausente; 01b/03b continuam bloqueadas.


## Estado após retomada — 2026-10-02

- 10c concluída: não há justificativa observada para grafo/cache; mantém-se a arquitetura canônica sem infraestrutura adicional.
- 10b e 10d bloqueadas por pré-condição factual/restore; nenhum embedding/serviço foi selecionado nem texto enviado.
