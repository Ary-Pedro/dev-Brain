---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[work/projects/megabrain-collector/_tasks/11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)]]"
id: cl-prev-docs-freshness-20261002
title: Diagramas Makesure/C4 e documentos derivados com prova de frescor contra o HEAD
type: subtask
status: todo
priority: medium
start: ""
due: ""
progress: 0
assignees:
  - "[[pedro cezar]]"
tags:
  - prevencao
  - arquitetura
  - documentacao
subtaskIds: []
dependencies: []
createdAt: 2026-10-02T09:00:00-03:00
updatedAt: 2026-10-02T09:00:00-03:00
---

# Diagramas Makesure/C4 e documentos derivados com prova de frescor contra o HEAD

Project: [[megabrain-collector|megabrain-collector]]
[[11-prevencao-de-impedimentos-recorrentes|Parent: P0 — Prevenção de impedimentos recorrentes]]
## Impedimentos tratados
- `07a` reaberto pela auditoria: diagramas gerados de `f14ee03`, HEAD posterior `b6bfe17`; worktree de runtime em `743a611`; árvore local `513030c` com alterações não commitadas.
- `docs/architecture/generated/` (layout antigo) diverge de `makesure/raspagem`: duas fontes.

## Causa raiz
Os artefatos são gerados **manualmente e uma vez**, sem carimbo verificável do commit e sem checagem de que ainda correspondem ao código; o repositório do código tem 3 estados diferentes (runtime, worktree, árvore local).

## Como resolver
1. Escolher a fonte canônica dos diagramas (`makesure/raspagem` **ou** `docs/architecture/generated`) e arquivar a outra como histórica.
2. `gerar.sh` grava `GERADO-DE.txt` (commit, dirty, data) ao lado dos SVGs.
3. Regenerar a partir do HEAD de integração (incluindo `redact_document`, `ops.py`, `llm_providers`).
4. Reconciliar os três estados do código (ver card de integração).

## Controle para não repetir
- Teste/CI: compara `GERADO-DE.txt` com `git rev-parse HEAD` e **avisa** quando o carimbo está atrasado em N commits que tocam `collector/`.
- Regra: card de diagrama só fecha `done` com carimbo igual ao HEAD de release.

## Critérios de aceite
- [ ] Fonte canônica definida; a outra marcada histórica.
- [ ] Diagramas regenerados do HEAD de integração com carimbo.
- [ ] Verificação de frescor automatizada.

## Origem
Criado em 2026-10-02 a partir dos impedimentos registrados em 01/10 e da auditoria do usuário sobre o código entregue. Nenhuma ação deste card foi executada ainda.
