---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[10-projecoes-vetoriais-grafo-cache|P9 — Prototipar projeções opcionais sem tocar a fonte da verdade]]"
id: cl-graph-cache-measurement-20260929
title: Medir necessidade real de grafo e cache
type: subtask
status: done
priority: low
start: ""
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - graph
  - cache
  - performance
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[07c-medir-workers-e-performance-de-banco|Medir gargalos de workers, filas e banco]]"
  - "[[10a-contrato-de-projecoes-e-selecao-vetorial|Definir contrato, ciclo de vida e opções do protótipo]]"
createdAt: 2026-09-29T13:47:00-03:00
updatedAt: 2026-10-02T15:29:00-03:00
---

# Medir necessidade real de grafo e cache

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[10-projecoes-vetoriais-grafo-cache|P9 — Prototipar projeções opcionais sem tocar a fonte da verdade]]

## Critérios de aceite

- [x] Grafo não foi comparado/adotado: nenhum uso multi-salto real ou violação de SLO/complexidade comprovada; SQL e relation tables continuam canônicos.
- [x] Não existe workload natural repetido medido que justifique cache; não há cache a projetar nem invalidar.
- [x] Sem projeção implantada, PostgreSQL/FTS permanece único caminho; nenhuma indisponibilidade de cache/grafo pode afetar a consulta canônica (N/A sem componente).
- [x] Decisão registra “não adotar”, sem instalar serviço especulativo.

## Medição e revisão — 2026-10-02

- SLO baseline real (30 chamadas locais sequenciais, conteúdo/banco reais, somente leitura): `/v2/knowledge/query` para entidade IoT com 2 registros: p50 70,07 ms, p95 77,90 ms; meta interna atual 500 ms. Não é série de tráfego de produção nem prova de carga.
- Fila real estava vazia (0 queued/running/eligible), então não há carga repetida de domínio que justifique cache; amostra de rota não é workload natural repetido. Sem evidência de consulta multi-salto excedendo SLO ou SQL difícil de manter, grafo não se justifica.
- Decisão: não instalar cache/grafo agora; manter PostgreSQL/FTS canônicos, sem mudança de código/schema/serviço. Reabrir apenas com logs de consultas reais repetidas ou multi-salto e violação/complexidade mensurável. Esta conclusão não substitui benchmark vetorial de `10b`.
- Confirmação do runtime: Compose real tinha filas sem backlog, nenhum Redis/Graphiti/projeção configurado. Sem seed/mock ou alteração de estado.
