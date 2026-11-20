---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId:
id: collector-operational-validation-20260924
title: Validar limites operacionais e exportar diagnóstico
type: task
status: done
priority: high
start: 2026-09-24
due: ""
progress: 100
assignees: []
tags:
  - api
  - qa
  - operação
  - dados
subtaskIds:
  - "[[mapear-inventario-e-exportar-json|Mapear inventário e exportar JSON]]"
  - "[[validar-crawl-controlado-e-limites|Validar crawl controlado e limites]]"
dependencies: []
createdAt: 2026-09-24T00:00:00-03:00
updatedAt: 2026-09-24T09:15:00-03:00
completed: 2026-09-24
---

Objetivo: medir o estado real dos dados já salvos sem reexecutar o inventário inteiro; gerar JSON local consumível pela aplicação; separar limites configurados, falhas esperadas de origem e bugs investigáveis.

Project: [[megabrain-collector|megabrain-collector]]

## Subtasks
- [x] [[mapear-inventario-e-exportar-json|Mapear inventário e exportar JSON]]
- [x] [[validar-crawl-controlado-e-limites|Validar crawl controlado e limites]]

## Progresso — 2026-09-24 (fechamento da sessão, commit f74fc5e)

Fechados os 4 itens que restavam pendentes de "realize todos os passos":

1. **Auditoria endpoint-por-endpoint** — todos os GET/POST/PUT/DELETE de `api.py`
   e `resource_routes.py` testados ao vivo contra o container real. Os únicos
   422/409 encontrados eram payload de teste incorreto (params faltando,
   `status` inválido no `Decision`), não bugs. Endpoints que mutariam config
   real de fonte (`PUT /v2/admin/sources/{source}`,
   `PUT/DELETE /v2/admin/feeds/{feed_id}/credential`) foram testados só no
   caminho 404 — não habilitei fonte real sem autorização explícita.
2. **RAM/CPU** — `docker stats` mostrou `collector-postgres` saturado a 93%
   do limite de 3.0 cpu (RAM em uso real era irrisória, ~80MB de 1GB).
   Gargalo era CPU, não memória. Subi `source-collector` 2.5→4.0 cpu e
   `collector-postgres` 3.0→5.0 cpu / 1024m→1536m em `compose.yaml` /
   `compose.postgres.yaml`. Redeploy confirmado saudável, headroom real
   (postgres ~1.3/5.0 cores sob a mesma carga).
3. **Bug de imagem quebrada no dashboard** — causa raiz real, achada rodando
   o dashboard de verdade e inspecionando o `media` de um doc real
   (`cineestacao.com`): o site colocava um valor estilo `srcset`
   (`"url 1x, url2 2x"`) direto no atributo `src`/`og:image` (bug de markup
   do próprio site); nosso parser levava a string inteira, gerando URL
   inválida após `urljoin`. Corrigido em `_https_image`
   (`collector/web.py`) pegando só o primeiro token antes de espaço — uma
   URL literal nunca tem espaço não-escapado. Teste novo adicionado,
   suite completa (332 passed), rebuild, redeploy, reprocessei o doc real
   via fila e confirmei no `changes` table que a mídia armazenada agora
   tem `https://i.ytimg.com/.../mqdefault.jpg` limpa (200 ao vivo).
4. **Commit** — `f74fc5e`, 31 arquivos (fix NUL byte, fix title None,
   fix srcset em imagem, SearXNG crawl queue, flag de idioma pt-BR,
   script de diagnóstico operacional, `/docs` público, tuning de CPU).
   `operational-report.json` deixado fora do commit (gitignored — é
   snapshot gerado, não código-fonte).

Sessão encerrada com working tree limpo e todos os 4 pendentes do
`megabrain-collector` resolvidos com validação ao vivo, não só testes
unitários.