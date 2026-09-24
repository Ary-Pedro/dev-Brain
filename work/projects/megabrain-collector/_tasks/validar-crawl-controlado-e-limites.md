---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "collector-operational-validation-20260924"
id: "collector-controlled-crawl-validation-20260924"
title: "Validar crawl controlado e limites"
type: "subtask"
status: "in_progress"
priority: "high"
start: "2026-09-24"
due: ""
progress: 0
assignees: []
tags: [crawl, qa, limites]
subtaskIds: []
dependencies: []
createdAt: "2026-09-24T00:00:00-03:00"
updatedAt: "2026-09-24T00:00:00-03:00"
completed: ""
---

Parent: [[validar-limites-operacionais-e-exportar-diagnostico|Validar limites operacionais e exportar diagnóstico]]

Confirmar limites reais no código e estado atual da fila. Classificar falhas: policy/origem/rede/bug. Não reprocessar em massa nem gerar tráfego externo sem decisão explícita.

## Progresso — 2026-09-24

- **Achado (bug real, não config):** `enqueue_inventory()` em `collector/crawl_queue.py` é chamado com `limit=5000` a cada keyword do `bulk_keyword_discovery.py`. Com `exploration_domains` já em ~4200+ linhas `pending` (nunca marcadas como não-pending), cada chamada faz 1 SELECT de ~4200 linhas + loop de ~4200 `INSERT` individuais — quase todos no-op via `ON CONFLICT(url) DO NOTHING`. Isso explica dois sintomas observados: fila "lenta" (round-trips desperdiçados a cada keyword) e `DeadlockDetected` recorrente em `enqueue_inventory` (transação grande tocando milhares de linhas do índice único, colidindo com `claim()`/outras chamadas concorrentes).
- **Fix em andamento:** trocar loop de INSERT único por INSERT em lote (chunks) numa única transação — reduz de ~4200 round-trips para poucos, encolhe a janela de lock.
- Ainda não classificado: quantos dos 613+ `failed` são policy_denied (esperado) vs erro real de rede/bug.
- Sem reprocessamento em massa disparado até aqui — só leitura + 1 fix cirúrgico no código.
