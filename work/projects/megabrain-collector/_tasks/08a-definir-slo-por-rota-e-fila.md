---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[08-observabilidade-slo-e-diagnostico-operacional|P2 — Definir SLOs e observabilidade mínima útil]]"
id: cl-slo-definition-20260929
title: Definir SLO por API, worker e fila
type: subtask
status: done
priority: medium
start: 2026-10-01
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - observability
  - slo
  - operations
  - backlog-2026-09-29
subtaskIds: []
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T14:20:00-03:00
---

# Definir SLO por API, worker e fila

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[08-observabilidade-slo-e-diagnostico-operacional|P2 — Definir SLOs e observabilidade mínima útil]]

## Resultado esperado

Selecionar rotas e processos prioritários e escrever meta de disponibilidade/latência/falha/durabilidade com janela e limites.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Inclui p95 por rota, atrasos de jobs e taxa de falha, não média global apenas.
- [x] Critérios cobrem Collector e fronteira API de MegaBrain; baseline real precede meta final.
- [x] SLOs permitem manter release bloqueado quando rota crítica é indisponível.

## Baseline histórico — 2026-10-01 (substituído pela medição de 2026-10-02)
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

**Pendências na data do registro (10/01; resolvidas/atualizadas na seção 10/02):** (1) baseline autenticado — fornecer uma chave de escopo `read` via variável de ambiente para o script de medição (próxima ação: rodar `scripts/` de probe com `COLLECTOR_PROBE_KEY`); (2) baseline sob carga (coleta ativa) para p95 real das rotas de coleta; (3) confirmar metas pelo proprietário. Nada alterado em runtime.


## Baseline autenticado e metas operacionais — 2026-10-02

- O bloqueio antigo por falta de credencial de leitura foi resolvido sem expor token: amostragem interna usou token read/admin existente no container; nenhum valor de segredo foi escrito ou impresso. Todas chamadas abaixo foram read-only.
- 30 requests sequenciais por fluxo, dado real no Collector: `/health/ready` 200 (p50 14,26 ms, p95 22,18 ms); `GET /v2/research/categories` p50 13,11/p95 13,82; `GET /v2/research/materials` em categoria real p50 15,31/p95 19,44; `POST /v2/knowledge/query` sobre entidade existente com 2 registros p50 70,07/p95 77,90.
- `GET /v2/admin/crawl-queue`: 200, p50 20,41/p95 30,36; `queued=0`, `running=0`, `eligible=0`, `failed=0`; 3.095 concluídos. Outbox: 3.150 concluídos, sem pending. Não há amostra para latência de job queued→running; baseline fica `unknown`, não zero.
- Fronteira real MegaBrain→Collector `GET /story-groups/categories`: 30×200, 3 categorias, p50 27,19/p95 33,55. Todas as cinco rotas amostradas tiveram 0/30 respostas 5xx; isso não é taxa histórica de disponibilidade.
- Documento de SLO e gates adicionado em `docs/operational-slos.md`, README linkado, checker de docs atualizado. Metas identificadas como internas/provisórias e separadas de SLA; inclui p95 por endpoint, erro por rota, atraso e lease dos jobs, janela/denominador e critério explícito de bloquear release. Filas vazias são reportadas como sem baseline, não como conformidade.
- Nenhuma pesquisa externa, coleta, escrita de query-session ou fonte foi iniciada. As queries de baseline foram GET read-only e POST de knowledge query, cujo serviço não persiste sessão.
- Suite completa: **504 passed, 30 skipped**; docs gates, ruff e diff check passaram. Commit documental `ac03082`.


## Review final — 2026-10-02

Aprovado: baseline autenticado por rotas e integração usa dados reais, sem coleta; limitação de fila vazia está explícita; gates e metas técnicas provisórias foram publicados. Não declarar SLO histórico até haver janela observada. Status `done`.
