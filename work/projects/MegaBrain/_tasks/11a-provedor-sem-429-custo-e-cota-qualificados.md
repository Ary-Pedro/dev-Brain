---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[work/projects/MegaBrain/_tasks/11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)]]"
id: mb-prev-provider-qualification-20261002
title: "Provedores qualificados: 429, custo e cota conhecidos antes de depender deles"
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
  - provedores
  - custo
  - ia
subtaskIds: []
dependencies: []
createdAt: 2026-10-02T09:10:00-03:00
updatedAt: 2026-10-02T09:10:00-03:00
---

# Provedores qualificados: 429, custo e cota conhecidos antes de depender deles

Project: [[MegaBrain|MegaBrain]]
Parent: [[11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes]]
## Impedimentos tratados
- `01c` blocked (custo/cota não confirmados), `03c` (roteiro real aprovado), `04c` (render MP4), cadeia `03`/`04`.
- API devolvia `429` do provedor ao gerar roteiro real; o catálogo local mantém custo/quota `unknown`.

## Causa raiz
Rotas entram no catálogo **sem qualificação**: não há registro de limite, custo e comportamento sob 429 por rota, nem um teste de capacidade barato e repetível. O fallback automático foi (corretamente) proibido na 07b, então um 429 vira bloqueio total.

## Como resolver
1. Ficha por rota no catálogo: fonte e data da declaração comercial, limite/min, custo/1k tokens (ou `unknown` explícito), `Retry-After` observado.
2. Probe de qualificação de custo mínimo (1 chamada JSON curta, teto de tokens) executado pelo dono e registrado; bloqueia a rota se falhar.
3. Rota "preferida" + rota "reserva" **escolhidas explicitamente pelo humano** e registradas por projeto; troca exige novo consentimento (sem fallback silencioso).
4. Painel mostra cooldown restante e a última causa (429 vs saldo vs circuito).
5. Definir qual rota é usada para o roteiro real de `03c` e confirmar quota antes de iniciar.

## Controle para não repetir
- Rota sem ficha de qualificação não pode ser selecionada para produção (gate no router).
- Teste que garante que o router levanta `NoRouteAvailableError` em vez de trocar a rota (já existe; manter na suíte).
- Alerta quando a cota estimada restante < consumo do próximo lote.

## Critérios de aceite
- [ ] Ficha de qualificação implementada e preenchida para as rotas de texto em uso.
- [ ] Rota principal e reserva escolhidas e registradas; probe executado.
- [ ] `01c` e `03c` com próximo passo executável; sem 429 no roteiro real.

## Origem
Criado em 2026-10-02 a partir dos impedimentos de 01/10 e da auditoria do usuário. Nenhuma ação deste card foi executada ainda.
