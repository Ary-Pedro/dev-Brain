---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[work/projects/megabrain-collector/_tasks/11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)]]"
id: cl-prev-domain-approval-queue-20261002
title: "Escoar a aprovação de domínios: fila de revisão em lote, quota padrão e política por tipo de domínio"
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
  - discovery
  - governanca
subtaskIds: []
dependencies: []
createdAt: 2026-10-02T09:00:00-03:00
updatedAt: 2026-10-02T09:00:00-03:00
---

# Escoar a aprovação de domínios: fila de revisão em lote, quota padrão e política por tipo de domínio

Project: [[megabrain-collector|megabrain-collector]]
[[11-prevencao-de-impedimentos-recorrentes|Parent: P0 — Prevenção de impedimentos recorrentes]]
## Impedimentos tratados
- `05b` blocked: teste real de crawl precisa de domínio aprovado e quota; hoje **0 domínios aprovados** e **50.024 candidatos `pending`**.
- `05` (pai), `09c` (governar origens/cotas) e o crawl contínuo ficam parados no mesmo gate.

## Causa raiz
O gate de aprovação é legítimo e deve ficar. O impedimento é que não há como o dono decidir **em escala**: um candidato por vez, sem priorização, sem modelo de quota nem categorias de risco. 50 mil pendentes nunca serão revisados manualmente.

## Como resolver
1. Agrupar candidatos por domínio e ranquear por ganho esperado (nº de candidatos, ausência de falhas, `policy_denied` histórico, robots permitido) — a coleta já tem `exploration_domains` (5.311).
2. Endpoint/relatório de leitura `GET /v2/admin/exploration-domains/review-queue` com os N domínios mais valiosos e o motivo do ranking (sem aprovar nada).
3. Perfis de aprovação pré-definidos (ex.: `leitura-baixo-risco`: finalidade, quota 20 URLs/1 req por 10 s, rights confirmados pelo dono) aplicáveis em lote por decisão explícita.
4. Rejeição em lote de classes inseguras (IP literal, TLD de risco, domínios com `policy_denied` recorrente).
5. Executar o teste real de `05b` com 1 domínio aprovado e registrar robots/rate/redirect.

## Controle para não repetir
- Painel/relatório mostra idade da fila de revisão; alerta (08c) quando `pending` cresce sem decisão por X dias.
- Autoaprovação continua proibida: teste que falha se qualquer caminho de código mudar `status` para `approved` sem ator humano.
- Toda decisão em lote registra ator, perfil e lista de domínios (auditável).

## Critérios de aceite
- [ ] Fila de revisão ranqueada disponível (somente leitura) e testada.
- [ ] Perfil de aprovação em lote documentado; dono aprovou ao menos 1 domínio com quota.
- [ ] Teste real de crawl de `05b` executado e registrado; 05b e 09c destravados.
- [ ] Teste de regressão: nenhuma autoaprovação.

## Origem
Criado em 2026-10-02 a partir dos impedimentos registrados em 01/10 e da auditoria do usuário sobre o código entregue. Nenhuma ação deste card foi executada ainda.
