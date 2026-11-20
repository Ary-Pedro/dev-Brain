---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[p1-—-restabelecer-evidência-de-runtime,-dados-e-release|P1 — Restabelecer evidência de runtime, dados e release]]"
id: cl-cross-service-readiness-20260929
title: Validar readiness cruzada Collector ↔ MegaBrain
type: subtask
status: done
priority: high
start: 2026-09-30
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - runtime
  - dba
  - release
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[01a-levantar-runtime-e-banco-atuais|Levantar runtime e banco reais em modo seguro]]"
  - "[[01b-aplicar-migrations-e-ensaiar-rollback|Aplicar migrations aditivas e ensaiar backup/restore/rollback]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-09-30T21:23:26-03:00
---

# Validar readiness cruzada Collector ↔ MegaBrain

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[01-estado-runtime-dados-e-release|P1 — Restabelecer evidência de runtime, dados e release]]

## Resultado esperado

Depois de levantar as duas aplicações, verificar escopos da chave, DNS/rede externa do Compose, `/health/ready` e endpoints reais que o MegaBrain consome.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Chamada a categorias/catalog/candidates/resolve passa pelo endereço/API e scope correto.
- [x] Recriar qualquer serviço conserva a rede externa necessária; readiness interna não mascara quebra de integração.
- [x] Evidência inclui status/resposta com texto redigido e evita mock/seed.


## Execução — 2026-09-30

- Em andamento. Próximo passo: validar API e configuração de rede real entre Collector e MegaBrain, sem mock/seed.


## Evidência cruzada — 2026-09-30 (parcial)

- MegaBrain e Collector conectados pelo overlay Compose `docker-compose.collector.yml`; `RADAR_COLLECTOR_URL` configurada como `http://source-collector:8080`. Chave correspondente do MegaBrain existe no Collector com escopos `read,collect` (segredo não exibido).
- MegaBrain real: `/health` 200; `/health/ready` 200 com checks locais de DB/migrations/data dir/ffmpeg/ffprobe; `/story-groups/categories` 200 e 3 categorias reais (`enquete`, `historias`, `novela_tropos`).
- Cliente real do MegaBrain consultou categorias e catálogo do Collector (200; 3 categorias; página com 2 blocos e cursor), executou busca combinada (201; 1 query, 3 candidatos) e resolveu ID (200; 1 resolvido, nenhum ausente).
- `/health/ready` do MegaBrain cobre apenas dependências locais; a integração foi verificada por chamada de fluxo. Rebuild/recriação do Collector no overlay e re-smoke após correção de relevância ainda pendentes.

## Review final — 2026-09-30 21:23 -03:00

- Collector recriado duas vezes por `docker compose up -d --build --wait`; PostgreSQL, SearXNG e serviço saudáveis. MegaBrain continuou a consultar `source-collector:8080` após a recriação.
- `GET /health/ready`: Collector `200 {"status":"ready"}`; MegaBrain `200` com database, migrations, data_dir, ffmpeg e ffprobe verdadeiros. `operations.dependencies()` no contêiner MegaBrain: postgres, migrations, media_directory, ffmpeg, redis, minio e collector verdadeiros; ressalva explícita: não qualifica modelos nem vídeo.
- Cliente real do MegaBrain: categorias 4; catálogo `noticias` 7 materiais (revisões mais recentes); `exploratory_only` gravou 2 query runs e retornou 5 fontes reais de 5 domínios, resolução 5/5; `stored_only` retornou 5 fontes atuais sem revisões duplicadas. Chave do MegaBrain possui `read,collect`; segredo não exposto.
- Gate cruzado fechado; qualidade editorial das fontes e fluxo audiovisual são tarefas separadas, ainda abertas.
