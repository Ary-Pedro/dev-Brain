---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[work/projects/MegaBrain/_tasks/11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)]]"
id: mb-prev-studio-reflects-backend-20261002
title: "Studio reflete as regras do backend: 409 Retry-After, replay idempotente, falhas do gate"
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
  - frontend
  - ux
subtaskIds: []
dependencies: []
createdAt: 2026-10-02T09:10:00-03:00
updatedAt: 2026-10-02T09:10:00-03:00
---

# Studio reflete as regras do backend: 409 Retry-After, replay idempotente, falhas do gate

Project: [[MegaBrain|MegaBrain]]
Parent: [[11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes]]
## Impedimentos tratados
- Itens deixados como "frontend fora de escopo" em 07a/07b/03b: UI não mostra `idempotent_replay`/`items_omitted`, nem 409 com `Retry-After`, nem `quality_gate.failures`.
- `05d` (UI por formato) blocked.

## Causa raiz
O backend avançou por contratos novos sem uma etapa obrigatória de adaptação do Studio; erros de política (409/429) chegam ao usuário sem explicação.

## Como resolver
1. Mapear cada código/campo novo do backend para um estado de tela (loading/erro/vazio/sucesso) — usar o agente `dev-uiux`.
2. Mensagem acionável para 409/429 com contagem regressiva de `Retry-After`.
3. Mostrar "resultado reaproveitado" no replay idempotente e a lista de candidatos por ID.
4. Teste de componente/e2e dos fluxos acima.

## Controle para não repetir
- Checklist de PR: mudança de contrato de API exige atualização do Studio ou card de adaptação ligado.

## Critérios de aceite
- [ ] Telas cobrem os quatro estados dos novos contratos.
- [ ] Testes de UI passando; acessibilidade verificada.

## Origem
Criado em 2026-10-02 a partir dos impedimentos de 01/10 e da auditoria do usuário. Nenhuma ação deste card foi executada ainda.
