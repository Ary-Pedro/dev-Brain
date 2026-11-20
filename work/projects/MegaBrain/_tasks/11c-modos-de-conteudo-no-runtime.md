---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[work/projects/MegaBrain/_tasks/11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)]]"
id: mb-prev-content-modes-runtime-20261002
title: Modos de conteúdo (notícias, vlog, coletânea) no runtime, não só em especificação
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
  - produto
  - modos
subtaskIds: []
dependencies: []
createdAt: 2026-10-02T09:10:00-03:00
updatedAt: 2026-10-02T09:10:00-03:00
---

# Modos de conteúdo (notícias, vlog, coletânea) no runtime, não só em especificação

Project: [[MegaBrain|MegaBrain]]
Parent: [[11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes]]
## Impedimentos tratados
- `05a` e `05d` blocked: especificações existem, mas a API segue centrada em `short_45s`; `05b/05c` e `10a` do Collector ficaram `done` por entregarem projeto/documentação.

## Causa raiz
O backlog separou "especificar" de "implementar" sem um card explícito de implementação por modo, então o `done` da especificação passa a impressão de que o modo existe.

## Como resolver
1. Introduzir `content_mode` (e subtópicos) no modelo e na API com migration aditiva, `short_45s` como padrão compatível.
2. Gate de qualidade e UI por formato (depende do contrato de roteiro 03a, já entregue).
3. Implementar um modo por vez, começando por notícias factuais (depende do Collector com evidência real).
4. Cada modo só fecha com um exemplo real aprovado.

## Controle para não repetir
- Padrão do kanban: par especificação/implementação; pai só fecha quando a implementação estiver `done`.
- Teste de contrato: todo modo declarado na especificação tem rota/campo correspondente na API.

## Critérios de aceite
- [ ] `content_mode` no runtime com compatibilidade para `short_45s`.
- [ ] Notícias factuais implementado com exemplo real; os demais agendados.
- [ ] 05a e 05d desbloqueados.

## Origem
Criado em 2026-10-02 a partir dos impedimentos de 01/10 e da auditoria do usuário. Nenhuma ação deste card foi executada ainda.
