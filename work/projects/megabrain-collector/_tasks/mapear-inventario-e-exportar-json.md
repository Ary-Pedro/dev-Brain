---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[validar-limites-operacionais-e-exportar-diagnóstico|Validar limites operacionais e exportar diagnóstico]]"
id: collector-inventory-json-20260924
title: Mapear inventário e exportar JSON
type: subtask
status: done
priority: high
start: 2026-09-24
due: ""
progress: 100
assignees: []
tags:
  - dados
  - diagnóstico
  - json
subtaskIds: []
dependencies: []
createdAt: 2026-09-24T00:00:00-03:00
updatedAt: 2026-09-24T09:15:00-03:00
completed: 2026-09-24
---

Parent: [[validar-limites-operacionais-e-exportar-diagnóstico|Validar limites operacionais e exportar diagnóstico]]

Criar exportação somente leitura: totais, estados, erros agrupados, amostras e limites. Não dispara crawl nem altera fila.

## Progresso — 2026-09-24

- Script `scripts/export_operational_report.py` já existia (criado em sessão anterior, não commitado). Validado: testes unitários (`tests/test_operational_report.py`, 2 passed) e execução real contra o container `source-collector-source-collector-1` com `COLLECTOR_DATABASE_URL` do postgres vivo — sem HTTP, sem mutação de fila.
- Saída real gerada em `operational-report.json` (raiz do repo, conforme documentado no README): 4246 total na fila, 3094 `completed`, 1152 `failed` classificados por categoria (`policy`/`origin`/`network`/`bug_candidate`). 2 amostras `bug_candidate` (1 `TypeError`, 1 `DataError`) — o `TypeError` é o mesmo bug de `attrs.get('title')` já corrigido em [[validar-crawl-controlado-e-limites]]; `DataError` ainda não investigado.
- Sem reprocessamento, sem chamada de rede além da leitura do Postgres.
