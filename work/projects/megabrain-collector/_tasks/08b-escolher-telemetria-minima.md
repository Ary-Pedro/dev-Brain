---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[08-observabilidade-slo-e-diagnostico-operacional|P2 — Definir SLOs e observabilidade mínima útil]]"
id: cl-minimal-telemetry-20260929
title: Escolher telemetria mínima e decidir OTel/SigNoz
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
dependencies:
  - "[[08a-definir-slo-por-rota-e-fila|Definir SLO por API, worker e fila]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T23:33:00-03:00
---

# Escolher telemetria mínima e decidir OTel/SigNoz

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[08-observabilidade-slo-e-diagnostico-operacional|P2 — Definir SLOs e observabilidade mínima útil]]

## Resultado esperado

Avaliar traces e outputs existentes em `makesure/raspagem/04-runtime/otel` e necessidades atuais; comparar logs/métricas estruturados com serviço dedicado antes de adicionar dependência.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Decisão inclui custo, retenção, segredo, manutenção e perguntas operacionais que serão respondidas.
- [x] Se OTel/SigNoz não tiver valor proporcional, documentar adiamento sem bloquear API.
- [x] Se aprovado, instalar incrementalmente e provar trace de request→worker→outbox sem payload sensível. (N/A: decisão é adiar; ver abaixo)

## Decisão — 2026-10-01: adiar OTel/SigNoz; adotar telemetria mínima já existente
**Evidência avaliada:** experimento isolado de 24/09 em `makesure/raspagem/04-runtime/otel` (Jaeger 2.10 + Postgres descartável + app instrumentada; `traces/RESUMO.txt`): 12 rotas HTTP com trace (ex.: `GET /v2/knowledge/search` 230,8 ms com 2 SELECT + 1 INSERT; `POST /v2/collections` 2.130 ms dominado por 1 chamada a `hn.algolia.com` de 1.975 ms) e 2 tipos de chamada de saída sem pai. **Limite do experimento:** amostra de traces órfãos veio de consulta limitada (`limit=1500`, 5 min) e o próprio resumo diz que não há denominador confiável; um único exercício, sem carga.

**O que o código já oferece hoje** (conferido em `agent/backlog-loop`): logs JSON de eventos com `error_type` sem payload (`collection_completed/failed`, `crawl_job_failed`, `crawl_jobs_failed`, `crawl_workers_stalled`, `knowledge_*_failed`, `llm_extraction_failed`, `internal_error`); `crawl_watchdog_loop` (1/min) detecta fila parada e novas falhas; `GET /health/ready` (DB/migrations); `GET /v2/admin/crawl-queue` (estatísticas); `scripts/export_operational_report.py` (diagnóstico somente leitura); runs em `knowledge_extraction_run` com `status/error_code/attempt` e `knowledge_outbox` com idade/erro — a fila de conhecimento é auditável por SQL.

**Comparação**
| Critério | OTel + Jaeger/SigNoz | Mínimo atual (logs JSON + SQL + watchdog) |
|---|---|---|
| Custo | Jaeger no experimento: 1 container com `mem_limit: 512m` (o Postgres de 512 MB era o banco descartável do app, não store de traces); SigNoz **não foi avaliado aqui** — custo de armazenamento a medir antes de qualquer adoção; +dependências OTel no container do collector (`read_only`, `mem_limit 768m`) | zero; já roda |
| Retenção | nova: traces com spans de DB/URL podem conter hosts/queries; definir TTL e alcance do expurgo (09b) | logs do Docker; sem texto-fonte (`error_type` apenas) |
| Segredo | exporter e atributos HTTP/DB precisam de allowlist para não exportar URL com token, query ou SQL com valores | já limpo (09a revisou `exc_info`) |
| Manutenção | versão do SDK/collector, sampling, dashboards | nenhuma nova |
| Perguntas respondidas | “por que esta rota/job foi lenta” (span por SELECT/chamada externa) | “está de pé? fila presa? falhou quantos? qual erro?” |

**Decisão:** adiar OTel/SigNoz (proporcionalidade). As perguntas operacionais de hoje (disponibilidade, fila presa, taxa de falha por tipo, atraso do outbox) são respondidas pelo mínimo; nenhuma delas exige trace distribuído, e o único valor extra comprovado do experimento (decompor latência por SELECT/chamada externa) não tem ainda um SLO violado que o peça.
**Gatilho para reabrir:** (a) p95 de uma rota crítica violar o SLO da 08a por causa não explicada por SQL/logs, ou (b) fronteira Collector↔MegaBrain precisar de correlação de request entre os dois serviços. Nesse caso instalar incrementalmente em ambiente descartável, com allowlist de atributos e prova request→worker→outbox sem payload.
**Próximo passo barato (sem dependência):** expor idade do item `knowledge_outbox` pendente mais antigo e do `crawl_queue` `queued` mais antigo em um endpoint admin de leitura (insumo direto dos SLOs de fila da 08a) — tarefa 08c.
**Dependência:** a 08a está `blocked` (baseline autenticado e metas do proprietário); esta decisão não depende das metas finais, mas deve ser revista quando elas existirem.


## Revisão final — 2026-10-01 23:33 -03:00

- Decisão revisada: evidência de experimento Jaeger limitado é descrita com seus limites; OTel/SigNoz são adiados por ausência atual de pergunta operacional/SLO que justifique dependência/custo; logs JSON, readiness, SQL e watchdog existem hoje. Gatilhos concretos de reabertura e a próxima ação barata (idade das filas na 08c) estão registrados.
- Critérios desta decisão atendidos. A dependência 08a bloqueada impede fechar o parent de observabilidade, mas não invalida a decisão de adiar instrumentação nesta fase. Nenhuma dependência foi instalada.
