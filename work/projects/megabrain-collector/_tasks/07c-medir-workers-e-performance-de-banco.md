---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[07-arquitetura-codigo-performance-e-documentacao-tecnica|P2 — Reauditar arquitetura, código morto e gargalos com evidência atual]]"
id: cl-worker-performance-audit-20260929
title: Medir gargalos de workers, filas e banco
type: subtask
status: blocked
priority: medium
start: ""
due: ""
progress: 85
assignees:
  - "[[pedro cezar]]"
tags:
  - arquitetura
  - performance
  - maintainability
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[01a-levantar-runtime-e-banco-atuais|Levantar runtime e banco reais em modo seguro]]"
  - "[[07a-atualizar-makesure-e-diagramas-do-codigo|Atualizar Makesure/C4 a partir do código e do runtime atuais]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T07:13:00-03:00
---

# Medir gargalos de workers, filas e banco

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[07-arquitetura-codigo-performance-e-documentacao-tecnica|P2 — Reauditar arquitetura, código morto e gargalos com evidência atual]]

## Resultado esperado

Medir impacto de loops no runtime API (relato atual: até 60 workers de crawl e 4 de knowledge), pools, leases, latências de SQL e backlog; não extrair serviços sem evidência.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Captura real apresenta p50/p95, backlog, espera de lease, erros e CPU/memória por worker/rota.
- [x] Plano aponta gargalo reproduzido e correção de menor risco antes de nova infraestrutura.
- [x] Nenhuma mudança de query/índice foi necessária; não houve benchmark sintético nem escrita em banco real.


## Medição real e correção — 2026-10-02

- Runtime Collector real: 60 workers de crawl + 4 de knowledge, sem jobs pendentes. 1.151 crawl archived, 3.095 completed; outbox 3.150 completed. Sem migration, coleta, seed ou escrita de dado de teste.
- Antes: `pg_stat_database` agregado +1.313 transações em 10 s (~131/s) com filas vazias; amostras Docker mostraram API 68–92% CPU e Postgres 105–123%. Essas métricas abrangem todo o database/container, não atribuem custo exato a um SQL.
- Correção `2a967fd`: limite configurável validado `COLLECTOR_CRAWL_WORKERS` 1–60, padrão 12; `web_slot` alinhado à concorrência. Polling de crawl/outbox ocioso usa backoff 250 ms→2 s e volta a 250 ms ao pegar trabalho. README e `.env.example` documentam limite e latência máxima de até 2 s para acordar fila ociosa.
- Runtime reconstruído com `--no-deps`; API ready. Valor efetivo 12. Sem jobs novos, 3 janelas reais de 5 s no PostgreSQL deram 112/96/104 transações (~20,8/s); antes da fase de backoff, 12 workers fixos deram 334/10 s (~33,4/s). No snapshot pós-backoff: API 14,7%, PostgreSQL 23,62%; CPU é amostra ruidosa, não SLO. Redução de transações estimada ~84% contra baseline, com fila ainda vazia.
- Suite completa: **504 passed, 30 skipped**; ruff nos arquivos novos e checker, ruff no `api.py` ignorando E701/E402 antigos, documentação/test repository e `git diff --check` passaram. Health live `/health/ready`=`ready`.
- Tradeoff: teto padrão reduz fetch paralelo, configurável até 60; não há prova de capacidade sob backlog real nesta janela. Monitorar throughput antes de subir o valor.


## Review — bloqueio remanescente — 2026-10-02

- Medição funcional real adicional: 30 chamadas read-only `/health/ready` p50 14,26 ms / p95 22,18 ms; `/v2/admin/crawl-queue` p50 20,41 ms / p95 30,36 ms. API respondeu 200. Fila: queued=0, running=0, completed=3.095, failed=0, expired=0, eligible=0.
- Faltou instrumentação de espera/idade de lease, métricas segregadas por worker e série p50/p95 persistente. Snapshot CPU/memória é agregado do container; não satisfaz “por worker/rota”. Nenhum backlog real foi observado para medir tempos de lease/erro. Não inventar observability que o runtime não expõe nem registrar task como concluída.
- A otimização `2a967fd` foi revisada; teste completo passou. Código está entregue, mas gate de métricas detalhadas segue bloqueado até a tarefa 08 de observabilidade instrumentar esses sinais. Sem escrita/seed e sem query/índice alterado.


## Retomada após fechar diagnóstico operacional — 2026-10-02

- A task 08 de observabilidade foi concluída; reabri esta tarefa para verificar se a nova rota read-only cobre as métricas que faltavam (p95, leases, erros e CPU/memória por worker). Vou usar somente leituras do runtime, sem benchmark sintético ou escrita.


## Rechecagem após observabilidade 08 — 2026-10-02 07:13 -03:00

- Snapshot real autenticado `GET /v2/admin/operational-diagnostics`: schema ready, read-only, zero network probes; fila crawl `queued=0/running=0/eligible=0/failed=0/expired=0`, outbox `pending=0/running=0/failed=0`. A rota não expõe `workers` nem `latency_p95`.
- `docker stats` é só agregado dos containers: Collector API 7,30% CPU/62,64 MiB; PostgreSQL 23,41%/165,7 MiB neste instante. Não é atribuição por worker/rota nem latência persistente.
- Resultado continua **blocked**: requisitos de latência p50/p95/lease por worker e telemetria por worker não existem no contrato. Não acrescentei métrica sintética nem infraestrutura sem dados que justifiquem. Sem fila ativa, não há latência real de lease para medir.
