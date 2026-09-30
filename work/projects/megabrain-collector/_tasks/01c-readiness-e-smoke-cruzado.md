---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-runtime-data-release-20260929"
id: "cl-cross-service-readiness-20260929"
title: "Validar readiness cruzada Collector ↔ MegaBrain"
type: "subtask"
status: "in-progress"
priority: "high"
start: "2026-09-30"
due: ""
progress: 70
assignees: ["[[pedro cezar]]"]
tags: ["runtime", "dba", "release", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-current-runtime-baseline-20260929", "cl-migration-backup-rollback-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-30T18:20:46-03:00"
---

# Validar readiness cruzada Collector ↔ MegaBrain

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[01-estado-runtime-dados-e-release|P1 — Restabelecer evidência de runtime, dados e release]]

## Resultado esperado

Depois de levantar as duas aplicações, verificar escopos da chave, DNS/rede externa do Compose, `/health/ready` e endpoints reais que o MegaBrain consome.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Chamada a categorias/catalog/candidates/resolve passa pelo endereço/API e scope correto.
- [ ] Recriar qualquer serviço conserva a rede externa necessária; readiness interna não mascara quebra de integração.
- [ ] Evidência inclui status/resposta com texto redigido e evita mock/seed.


## Execução — 2026-09-30

- Em andamento. Próximo passo: validar API e configuração de rede real entre Collector e MegaBrain, sem mock/seed.


## Evidência cruzada — 2026-09-30 (parcial)

- MegaBrain e Collector conectados pelo overlay Compose `docker-compose.collector.yml`; `RADAR_COLLECTOR_URL` configurada como `http://source-collector:8080`. Chave correspondente do MegaBrain existe no Collector com escopos `read,collect` (segredo não exibido).
- MegaBrain real: `/health` 200; `/health/ready` 200 com checks locais de DB/migrations/data dir/ffmpeg/ffprobe; `/story-groups/categories` 200 e 3 categorias reais (`enquete`, `historias`, `novela_tropos`).
- Cliente real do MegaBrain consultou categorias e catálogo do Collector (200; 3 categorias; página com 2 blocos e cursor), executou busca combinada (201; 1 query, 3 candidatos) e resolveu ID (200; 1 resolvido, nenhum ausente).
- `/health/ready` do MegaBrain cobre apenas dependências locais; a integração foi verificada por chamada de fluxo. Rebuild/recriação do Collector no overlay e re-smoke após correção de relevância ainda pendentes.
