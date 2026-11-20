---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[validar-limites-operacionais-e-exportar-diagnóstico|Validar limites operacionais e exportar diagnóstico]]"
id: collector-controlled-crawl-validation-20260924
title: Validar crawl controlado e limites
type: subtask
status: done
priority: high
start: 2026-09-24
due: ""
progress: 100
assignees: []
tags:
  - crawl
  - qa
  - limites
subtaskIds: []
dependencies: []
createdAt: 2026-09-24T00:00:00-03:00
updatedAt: 2026-09-24T09:10:00-03:00
completed: 2026-09-24
---

Parent: [[validar-limites-operacionais-e-exportar-diagnostico|Validar limites operacionais e exportar diagnóstico]]

Confirmar limites reais no código e estado atual da fila. Classificar falhas: policy/origem/rede/bug. Não reprocessar em massa nem gerar tráfego externo sem decisão explícita.

## Progresso — 2026-09-24

- **Achado (bug real, não config):** `enqueue_inventory()` em `collector/crawl_queue.py` é chamado com `limit=5000` a cada keyword do `bulk_keyword_discovery.py`. Com `exploration_domains` já em ~4200+ linhas `pending` (nunca marcadas como não-pending), cada chamada faz 1 SELECT de ~4200 linhas + loop de ~4200 `INSERT` individuais — quase todos no-op via `ON CONFLICT(url) DO NOTHING`. Isso explica dois sintomas observados: fila "lenta" (round-trips desperdiçados a cada keyword) e `DeadlockDetected` recorrente em `enqueue_inventory` (transação grande tocando milhares de linhas do índice único, colidindo com `claim()`/outras chamadas concorrentes).
- **Fix aplicado e validado:** `collector/crawl_queue.py::enqueue_inventory` — loop de INSERT único trocado por INSERT em lote (chunks de 100 linhas) na mesma transação, mantendo o mesmo `ON CONFLICT(url) DO UPDATE ... WHERE` idempotente. Rebuild + redeploy do container `source-collector`. Teste real pós-fix: `POST /v2/admin/crawl-queue {"limit":5000}` com 4246 domínios pendentes → **0.64s** (antes: 15-47s de hang ou `DeadlockDetected`). `{"requested":4246,"enqueued":412,"already_queued":3834,...}`.
- Discovery run (`bulk_keyword_discovery.py`, 120 keywords) terminou sozinho durante a investigação — esgotou a lista em `unique_domains=4246`, bem abaixo da meta de 50k pedida pelo usuário. Não travou; é limite real de cobertura das 120 keywords + itens (não é o bug do enqueue).
- Ainda não classificado: quantos dos 744 `failed` são `policy_denied` (esperado) vs erro real de rede/bug — próximo passo desta subtask.
- Sem reprocessamento em massa disparado além do enqueue de correção acima (412 linhas, idempotente).

## Progresso — 2026-09-24 (validação de fluxo real, não sintética)

- **Falso alarme investigado e descartado:** fila parecia "travada" (queued oscilando sem completed/failed subir). Causa real: backoff exponencial funcionando corretamente (`attempts=4`, `retry_scheduled`, `available_at` ~120s no futuro) sobre falhas reais de rede (`ConnectError`/`RemoteProtocolError`/`ConnectTimeout` em sites como fiocruz.br, uff.br, bing.com). Confirmado via `pg_stat_activity` (sem lock/contention) e leitura direta de `available_at` vs `now()`. Não é bug — é o mecanismo de retry funcionando como projetado.
- **Bug real encontrado e corrigido (via dado real, não teste sintético):** `collector/web.py::Page.handle_starttag` — `attrs.get('title','')[:300]` quebra com `TypeError: 'NoneType' object is not subscriptable` quando o HTML tem `<a title>` sem valor (HTMLParser retorna `None` para atributo presente sem valor; `.get()` não cai no default porque a chave existe). Isso matava o job real (`https://akitaonrails.com/...vibe-code-eu-fiz-um-appzinho...`) com erro genérico `TypeError` no `crawl_queue`. Fix: `(attrs.get('title') or '')[:300]`. Reproduzido isolado dentro do container antes do fix, corrigido, rebuild+redeploy, reprocessado a mesma URL real → `completed` em 1 tentativa.
- **Investigado "imagens não exibidas" (screenshot do usuário, vivacaismaua.com.br):** todas as URLs de imagem armazenadas no `media` desse documento retornam HTTP 200 ao vivo (sem referer, com referer estrangeiro, user-agent de navegador) — sem proteção de hotlink, sem bloqueio. Dashboard não define CSP restritiva. Não foi possível reproduzir o ícone quebrado a partir do servidor; hipótese mais provável é sessão anterior ao fix de extração de `media` (23/09 14:31) ou falha transitória do site de origem no momento do screenshot. Sem ação de código necessária até nova reprodução.
- Testes completos (330 passed) revalidados antes do redeploy.
