---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[06-reconciliacao-global-e-renders-legados|P2 — Reconciliar histórias paginadas e proteger artefatos legados]]"
id: mb-legacy-render-audit-20260929
title: Auditar renders legados antes de validação ou publicação
type: subtask
status: done
priority: medium
start: ""
due: ""
progress: 100
assignees:
  - "[[pedro cezar]]"
tags:
  - acervo
  - integridade
  - legado
  - backlog-2026-09-29
subtaskIds: []
dependencies: []
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T07:03:00-03:00
---

# Auditar renders legados antes de validação ou publicação

Project: [[MegaBrain|MegaBrain]]
Parent: [[06-reconciliacao-global-e-renders-legados|P2 — Reconciliar histórias paginadas e proteger artefatos legados]]

## Resultado esperado

Inspecionar todos os renders legados relevantes, não só metadados; classificar origem, marcações/fonte queimadas, qualidade e validade do status.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Cada MP4 auditado tem ffprobe, inspeção de quadros e revisão técnica de áudio/conteúdo; auxiliares foram inspecionados conforme o tipo (poster visual, `.part` ffprobe inválido).
- [x] Artefatos com crédito/fonte incorporados, sem proveniência ou sem revisão ficam claramente pendentes/arquivados.
- [x] Nada foi apagado/publicado; cada decisão de manter/bloquear/arquivar candidato está registrada.


## Execução iniciada — 2026-10-02

- Vou identificar os renders persistidos no banco/volumes reais, inventariar origem e estado, então inspecionar arquivo com `ffprobe`, quadros e áudio. Sem publicar ou apagar artefato.


## Execução e evidências — 2026-10-02

- Auditoria real de 4 registros `videos`, 4 downloads pelo endpoint, arquivos correlatos, legendas, manifesto, ROTEIRO, poster e b-roll. Relatório: `docs/audits/legacy-render-audit-2026-10-02.md`.
- Achados: vídeo 1 failed/gated, sem trend/proveniência, `manifest=rendered` contradiz o DB, b-roll sem origem/licença, poster incompatível e `.part` inválido; vídeo 3 roteiro genérico e revisão pendente; vídeos 4/5 duplicam trend, texto e SRT. Três `rendered` têm script `drafted` e `human_review=pending`; `posts` = 0. Todos bloqueados de promoção; sem apagar ou publicar.
- Consertei o volume de mídia configurável no Compose (`MEGABRAIN_DATA_VOLUME`, default `./data`); worktree estava montando pasta vazia e os downloads devolviam 404. Com volume compartilhado correto, readiness/categorias 200 e downloads dos quatro MP4s 200 com SHA-256 exatos.
- `ffprobe`: quatro MP4s H.264/AAC; três boletins 720×1280/24 fps; narração 24 kHz mono. Medição: média ~−27 dB, picos −2,5 a −4,7 dB; sem clipping nem silêncio >0,5 s abaixo de −45 dB. Escuta subjetiva não disponível nesta sessão; voz permanece pendente de revisão humana, explícito no relatório.
- Validação: `make docs-check`; `git diff --check`; `docker compose config -q`; API real pronta; Collector 3 categorias; HTTP 200 em `/videos/{id}/download` para ids 1, 3, 4, 5.
