---
pm-task: true
projectId: "3pm9jk24mtvrrmkl"
parentId: "cl-runtime-data-release-20260929"
id: "cl-migration-backup-rollback-20260929"
title: "Aplicar migrations aditivas e ensaiar backup/restore/rollback"
type: "subtask"
status: "todo"
priority: "high"
start: ""
due: ""
progress: 0
assignees: ["[[pedro cezar]]"]
tags: ["runtime", "dba", "release", "backlog-2026-09-29"]
subtaskIds: []
dependencies: ["cl-current-runtime-baseline-20260929"]
createdAt: "2026-09-29T12:10:00-03:00"
updatedAt: "2026-09-29T13:47:00-03:00"
---

# Aplicar migrations aditivas e ensaiar backup/restore/rollback

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[01-estado-runtime-dados-e-release|P1 — Restabelecer evidência de runtime, dados e release]]

## Resultado esperado

Fechar gate P1 do plano: verificar migrations de conhecimento no PostgreSQL alvo, tirar backup verificável e testar restauração/rollback em ambiente isolado antes de aceitar dados LIVE.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite
- [ ] Conferir Observation, Event e Assessment aditivos; tempos `published_at`, `observed_at`, `event_at`, `valid_from/to` e precisão/origem quando conhecidos.
- [ ] Todo registro factual requer `evidence_id` e mantém document/revision/locator/span; provar duas versões temporais sem sobrescrita.
- [ ] Conferir Observation, Event e Assessment aditivos; tempos `published_at`, `observed_at`, `event_at`, `valid_from/to` e precisão/origem quando conhecidos.
- [ ] Todo registro factual requer `evidence_id` e mantém document/revision/locator/span; provar duas versões temporais sem sobrescrita.

- [ ] Ledger/schema não tem drift; cada migration é aplicada pela rotina documentada, nunca por SQL improvisado em produção.
- [ ] Backup restaura em banco isolado e rollback documentado preserva compatibilidade/recuperação.
- [ ] Release continua bloqueado até aprovação do proprietário e evidência do ensaio.
