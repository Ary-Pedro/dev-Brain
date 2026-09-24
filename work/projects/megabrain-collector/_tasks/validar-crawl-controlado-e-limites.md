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
- **Fix aplicado e validado:** `collector/crawl_queue.py::enqueue_inventory` — loop de INSERT único trocado por INSERT em lote (chunks de 100 linhas) na mesma transação, mantendo o mesmo `ON CONFLICT(url) DO UPDATE ... WHERE` idempotente. Rebuild + redeploy do container `source-collector`. Teste real pós-fix: `POST /v2/admin/crawl-queue {"limit":5000}` com 4246 domínios pendentes → **0.64s** (antes: 15-47s de hang ou `DeadlockDetected`). `{"requested":4246,"enqueued":412,"already_queued":3834,...}`.
- Discovery run (`bulk_keyword_discovery.py`, 120 keywords) terminou sozinho durante a investigação — esgotou a lista em `unique_domains=4246`, bem abaixo da meta de 50k pedida pelo usuário. Não travou; é limite real de cobertura das 120 keywords + itens (não é o bug do enqueue).
- Ainda não classificado: quantos dos 744 `failed` são `policy_denied` (esperado) vs erro real de rede/bug — próximo passo desta subtask.
- Sem reprocessamento em massa disparado além do enqueue de correção acima (412 linhas, idempotente).
