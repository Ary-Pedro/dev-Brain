---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-observability-slo-20260929"
id: "cl-slo-definition-20260929"
title: "Definir SLO por API, worker e fila"
type: "subtask"
status: "in-progress"
priority: "medium"
start: "2026-10-01"
due: ""
progress: 55
assignees: ["[[pedro cezar]]"]
tags: ["observability", "slo", "operations", "backlog-2026-09-29"]
subtaskIds: []
dependencies: []
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-10-02T13:33:00-03:00"
---

# Definir SLO por API, worker e fila

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[08-observabilidade-slo-e-diagnostico-operacional|P2 — Definir SLOs e observabilidade mínima útil]]

## Resultado esperado

Selecionar rotas e processos prioritários e escrever meta de disponibilidade/latência/falha/durabilidade com janela e limites.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Inclui p95 por rota, atrasos de jobs e taxa de falha, não média global apenas.
- [ ] Critérios cobrem Collector e fronteira API de MegaBrain; baseline real precede meta final.
- [ ] SLOs permitem manter release bloqueado quando rota crítica é indisponível.

## Baseline parcial e SLO provisório — 2026-10-01
**Medição:** 30 requisições sequenciais por rota, dentro do container `source-collector` (loopback, sem rede), 2026-10-01 ~11:05 -03, stack em repouso (fila `crawl_queue` sem itens `queued/running`; ver 01a).
| Rota | HTTP | p50 | p95 | max |
|---|---|---|---|---|
| `GET /health` | 200 ×30 | 1,2 ms | 3,9 ms | 16,0 ms |
| `GET /health/ready` | 200 ×30 | 11,8 ms | 16,4 ms | 30,1 ms |
| 9 rotas autenticadas (`/v2/changes`, `/v2/research/*`, `/v2/knowledge/search`, `/v2/admin/*`, `/v1|v2/sources`) | **401 ×30** | 0,8–3,1 ms | ≤ 8,1 ms | — |
As latências das rotas autenticadas acima são só do **401** (rejeição de auth), **não** do trabalho real — não servem de baseline. O container não expõe uma chave única utilizável (`COLLECTOR_API_KEY` vazio; só `COLLECTOR_ACCESS_KEYS` composto) e não extraí tokens de lá.

**SLO provisório (a confirmar após baseline autenticado)**
| Alvo | Indicador | Janela | Meta | Release bloqueado se |
|---|---|---|---|---|
| `/health` | disponibilidade, p95 | 30 dias | 99,9% ; p95 ≤ 50 ms | `/health` ≠ 200 por > 1 min |
| `/health/ready` | disponibilidade, p95 | 30 dias | 99,5% ; p95 ≤ 250 ms | `ready` ≠ 200 por > 5 min (inclui DB/migrations) |
| rotas de leitura críticas (`/v2/research/catalog|materials`, `/v2/knowledge/search`) | p95 por rota (não média global) | 7 dias | **a definir após baseline** (hipótese: p95 ≤ 500 ms, erro 5xx ≤ 0,5%) | rota crítica indisponível 5xx > 5% em 10 min |
| `POST /v2/research/*` (coleta pontual) | taxa de falha, p95 | 7 dias | **a definir** (depende de rede externa/SearXNG) | falhas > 20% em 1 h |
| fila `crawl_queue` | atraso de job (queued→running p95), jobs `failed`/total | 24 h | atraso p95 ≤ 5 min com workers ativos; falha ≤ 5% **excluindo** `policy_denied` (hoje 17,6% do histórico, ver 05a) | `running` com lease expirada > 15 min |
| `knowledge_outbox` | idade do item `pending` mais antigo | 24 h | ≤ 10 min | idade > 1 h |

**Pendências para fechar (por isso `blocked`):** (1) baseline autenticado — fornecer uma chave de escopo `read` via variável de ambiente para o script de medição (próxima ação: rodar `scripts/` de probe com `COLLECTOR_PROBE_KEY`); (2) baseline sob carga (coleta ativa) para p95 real das rotas de coleta; (3) confirmar metas pelo proprietário. Nada alterado em runtime.
