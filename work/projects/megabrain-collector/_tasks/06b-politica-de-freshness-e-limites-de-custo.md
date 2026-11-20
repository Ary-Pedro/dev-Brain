---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[06-idempotencia-frescor-e-reavaliacao|P1/P2 — Fechar idempotência, retry e política de freshness]]"
id: cl-freshness-policy-20260929
title: Definir política de freshness antes de agendar revisão
type: subtask
status: blocked
priority: medium
start: ""
due: ""
progress: 30
assignees:
  - "[[pedro cezar]]"
tags:
  - jobs
  - idempotencia
  - freshness
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[06a-garantir-idempotencia-de-jobs-e-retries|Garantir idempotência dos dois fluxos de jobs]]"
  - "[[04b-definir-limiares-de-qualidade-e-cobertura|Definir limiares de qualidade e cobertura]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T12:10:00-03:00
---

# Definir política de freshness antes de agendar revisão

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[06-idempotencia-frescor-e-reavaliacao|P1/P2 — Fechar idempotência, retry e política de freshness]]

## Resultado esperado

Medir custo/importância de claim e definir quais records vencem, cadência, quota e limites antes de habilitar schedule automático de P7.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [ ] Schedule permanece desligado até política e quotas aprovadas/configuradas.
- [ ] Queries idempotentes/lease impedem duplicação e têm circuit breaker/backoff.
- [ ] Painel mostra custo/volume, próxima execução e opção de pausa.


## Auditoria do runtime e impedimento — 2026-10-02

- `04b` já define gates provisórios, denominadores e reação a freshness desconhecida; schedule de revisão continua explicitamente desligado em `PLANEJAMENTO.md` P7.
- Busca de callsites: `knowledge_refresh.schedule_stale()` não é chamado pelo runtime; só existe a implementação de planejamento/teste. Não há worker/scheduler de refresh, endpoint de pausa/next-run ou UI de freshness/custo. `/v2/admin/stale-claims` apenas lista claims vencidos.
- Há lease/idempotência nos jobs de coleta/crawl em outra fila, mas isso não prova circuit breaker/cota de agendamento da revisão. Nenhum custo real de refresh pode ser exibido antes de existir executor/provedor e política com importância/cadência configuradas.
- Decisão segura: manter schedule desligado. O item exige painel/controles de uma feature ainda sem consumidor; implementá-los agora criaria estado/UI sem efeito e pareceria configuração ativa. Bloqueado até decisão de produto e executor/custo reais; não inventar métrica ou simular execução.
