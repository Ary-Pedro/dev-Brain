---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[work/projects/megabrain-collector/_tasks/11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)]]"
id: cl-prev-integration-release-20261002
title: "Integração e release: unificar worktrees, runtime e árvore local; checklist de deploy"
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
  - git
  - devops
subtaskIds: []
dependencies: []
createdAt: 2026-10-02T09:00:00-03:00
updatedAt: 2026-10-02T09:00:00-03:00
---

# Integração e release: unificar worktrees, runtime e árvore local; checklist de deploy

Project: [[megabrain-collector|megabrain-collector]]
[[11-prevencao-de-impedimentos-recorrentes|Parent: P0 — Prevenção de impedimentos recorrentes]]
## Impedimentos tratados
- Auditoria do usuário: runtime em `743a611`; árvore local `513030c` com alterações não commitadas; merge em conflito deixado em `.worktrees/megabrain` (desfeito).
- Trabalho desta sessão está só em branches `agent/*` (collector: `agent/backlog-loop`, `agent/ops`; MegaBrain: `agent/backlog-loop`), **nada em `main`**, containers rodando código antigo.
- Migration `20260930_01_script_approval_provenance.sql` e correções de roteamento (07b) pendentes de aplicar/reiniciar.
- `tests/test_repository.py` falha em worktree (`.git` é arquivo) e mascara regressões reais.

## Causa raiz
Várias frentes (Codex, agentes paralelos, auditoria) alteram **cópias diferentes** do mesmo repo sem um ponto de integração e sem checklist de release; o container usa uma imagem de commit que ninguém registrou.

## Como resolver
1. Definir a branch de integração por projeto e o dono do merge; resolver conflitos uma vez, com testes.
2. Fazer `test_repository.py` entender worktree (usar `git rev-parse --git-dir`) ou excluí-lo explicitamente.
3. Checklist de release: aplicar migrations (`make migrate`/rotina documentada), reconstruir imagem, reiniciar `megabrain-api`/`temporal-worker`, smoke de `/health/ready` e contrato, registrar commit implantado.
4. Registrar o commit implantado em `/health/ready` ou arquivo de build (label da imagem).

## Controle para não repetir
- O endpoint de saúde expõe `build.commit`; o relatório de release compara com a branch de integração.
- Proibido editar a árvore principal fora do fluxo de integração (convenção + hook de aviso para working tree suja).

## Critérios de aceite
- [ ] Branch de integração definida e mesclada para os dois projetos, suíte verde.
- [ ] `test_repository.py` verde em worktree.
- [ ] Checklist de release executado uma vez; commit implantado visível.

## Origem
Criado em 2026-10-02 a partir dos impedimentos registrados em 01/10 e da auditoria do usuário sobre o código entregue. Nenhuma ação deste card foi executada ainda.
