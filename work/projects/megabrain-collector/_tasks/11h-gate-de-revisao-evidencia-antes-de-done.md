---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[work/projects/megabrain-collector/_tasks/11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)]]"
id: cl-prev-review-gate-20261002
title: "Gate de revisão: critérios [x] só com evidência reproduzível e dependências refletidas nos cards-pai"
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
  - processo
  - qualidade
subtaskIds: []
dependencies: []
createdAt: 2026-10-02T09:00:00-03:00
updatedAt: 2026-10-02T09:00:00-03:00
---

# Gate de revisão: critérios [x] só com evidência reproduzível e dependências refletidas nos cards-pai

Project: [[megabrain-collector|megabrain-collector]]
[[11-prevencao-de-impedimentos-recorrentes|Parent: P0 — Prevenção de impedimentos recorrentes]]
## Impedimentos tratados
- `01b` tinha critério de recovery [x] sem prova; 07a ficou `done` com diagrama atrasado; cards-pai ficaram `blocked` por dependências (a auditoria notou que "vários cards-pai só refletem esses bloqueios").
- Em 4 de 4 entregas de subagentes, a revisão independente achou defeitos que o relatório não citava.

## Causa raiz
A transição para `done` não tem checklist objetivo, e o status dos pais é editado à mão, então desvia da realidade dos filhos.

## Como resolver
1. Checklist único de revisão (suíte reexecutada com o env do projeto; diff contra baseline no backend real; respostas "vazias" que escondem estado; cada [x] ligado a comando/teste/arquivo:linha).
2. Script `tools/kanban_lint.py`: falha se `done` tem [ ] ou [x] sem referência; recalcula o status esperado do pai a partir dos filhos e lista divergências.
3. Etiqueta `bloqueado-por:<id>` obrigatória em todo `blocked`, para que o pai derive dela.

## Controle para não repetir
- Lint roda antes de cada fechamento de grupo.
- Revisão por segundo agente/humano diferente do implementador para cards de segurança, dados e contrato.

## Critérios de aceite
- [ ] Checklist publicado no vault (`dev-Brain/know/`).
- [ ] `kanban_lint.py` roda nos dois projetos e aponta zero divergência após correção.
- [ ] Cards-pai atualizados a partir dos filhos.

## Origem
Criado em 2026-10-02 a partir dos impedimentos registrados em 01/10 e da auditoria do usuário sobre o código entregue. Nenhuma ação deste card foi executada ainda.
