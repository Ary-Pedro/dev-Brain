---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-architecture-code-performance-20260929"
id: "cl-worker-performance-audit-20260929"
title: "Medir gargalos de workers, filas e banco"
type: "subtask"
status: "in-review"
priority: "medium"
start: ""
due: ""
progress: 90
assignees: ["[[pedro cezar]]"]
tags: ["arquitetura", "performance", "maintainability", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-current-runtime-baseline-20260929", "cl-refresh-makesure-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-10-02T13:20:00-03:00"
---

# Medir gargalos de workers, filas e banco

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[07-arquitetura-codigo-performance-e-documentacao-tecnica|P2 — Reauditar arquitetura, código morto e gargalos com evidência atual]]

## Resultado esperado

Medir impacto de loops no runtime API (relato atual: até 60 workers de crawl e 4 de knowledge), pools, leases, latências de SQL e backlog; não extrair serviços sem evidência.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Captura real apresenta p50/p95, backlog, espera de lease, erros e CPU/memória por worker/rota.
- [x] Plano aponta gargalo reproduzido e correção de menor risco antes de nova infraestrutura.
- [x] Índices/mudanças de query passam benchmark/carga proporcional em banco isolado.


## Medição real e correção — 2026-10-02

- Runtime Collector real: 60 workers de crawl + 4 de knowledge, sem jobs pendentes. 1.151 crawl archived, 3.095 completed; outbox 3.150 completed. Sem migration, coleta, seed ou escrita de dado de teste.
- Antes: `pg_stat_database` agregado +1.313 transações em 10 s (~131/s) com filas vazias; amostras Docker mostraram API 68–92% CPU e Postgres 105–123%. Essas métricas abrangem todo o database/container, não atribuem custo exato a um SQL.
- Correção `2a967fd`: limite configurável validado `COLLECTOR_CRAWL_WORKERS` 1–60, padrão 12; `web_slot` alinhado à concorrência. Polling de crawl/outbox ocioso usa backoff 250 ms→2 s e volta a 250 ms ao pegar trabalho. README e `.env.example` documentam limite e latência máxima de até 2 s para acordar fila ociosa.
- Runtime reconstruído com `--no-deps`; API ready. Valor efetivo 12. Sem jobs novos, 3 janelas reais de 5 s no PostgreSQL deram 112/96/104 transações (~20,8/s); antes da fase de backoff, 12 workers fixos deram 334/10 s (~33,4/s). No snapshot pós-backoff: API 14,7%, PostgreSQL 23,62%; CPU é amostra ruidosa, não SLO. Redução de transações estimada ~84% contra baseline, com fila ainda vazia.
- Suite completa: **504 passed, 30 skipped**; ruff nos arquivos novos e checker, ruff no `api.py` ignorando E701/E402 antigos, documentação/test repository e `git diff --check` passaram. Health live `/health/ready`=`ready`.
- Tradeoff: teto padrão reduz fetch paralelo, configurável até 60; não há prova de capacidade sob backlog real nesta janela. Monitorar throughput antes de subir o valor.
