---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[work/projects/MegaBrain/_tasks/11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)]]"
id: mb-prev-release-smoke-20261002
title: "Release do MegaBrain: aplicar migration, reiniciar workers e provar o runtime atual"
type: subtask
status: todo
priority: high
start: ""
due: ""
progress: 0
assignees:
  - "[[pedro cezar]]"
tags:
  - prevencao
  - release
  - devops
subtaskIds: []
dependencies: []
createdAt: 2026-10-02T09:10:00-03:00
updatedAt: 2026-10-02T09:10:00-03:00
---

# Release do MegaBrain: aplicar migration, reiniciar workers e provar o runtime atual

Project: [[MegaBrain|MegaBrain]]
Parent: [[11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes]]
## Impedimentos tratados
- Migration `20260930_01_script_approval_provenance.sql` não aplicada em runtime; `megabrain-api` e `temporal-worker` precisam reiniciar para carregar `router.py`/`script_gen.py`.
- Auditoria: merge incompleto em conflito foi deixado em `.worktrees/megabrain` (desfeito); a árvore principal tem diffs sem commit.

## Causa raiz
Não há procedimento único de promoção; o runtime roda um estado que ninguém consegue nomear por commit.

## Como resolver
1. Integrar `agent/backlog-loop` em branch de integração com suíte verde (ver card 11g do Collector).
2. `make migrate` em banco de teste, depois no real (com backup).
3. Rebuild/restart dos serviços e smoke: `/health`, geração de um roteiro de teste sem provedor externo (fake), 409 com `Retry-After`.
4. Registrar o commit implantado.

## Controle para não repetir
- Smoke versionado e executado a cada release; falha impede marcar cards de runtime `done`.

## Critérios de aceite
- [ ] Migration aplicada com backup e rollback ensaiados.
- [ ] Serviços reiniciados e smoke verde; commit implantado registrado.

## Origem
Criado em 2026-10-02 a partir dos impedimentos de 01/10 e da auditoria do usuário. Nenhuma ação deste card foi executada ainda.
