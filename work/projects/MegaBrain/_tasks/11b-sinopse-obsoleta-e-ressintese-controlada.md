---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[work/projects/MegaBrain/_tasks/11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)]]"
id: mb-prev-stale-synopsis-20261002
title: "Sinopse obsoleta: refazer/revisar após mudança de fontes sem quebrar o fluxo"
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
  - integracao
  - historias
  - ux
subtaskIds: []
dependencies: []
createdAt: 2026-10-02T09:10:00-03:00
updatedAt: 2026-10-02T09:10:00-03:00
---

# Sinopse obsoleta: refazer/revisar após mudança de fontes sem quebrar o fluxo

Project: [[MegaBrain|MegaBrain]]
Parent: [[11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes]]
## Impedimentos tratados
- **Reabertos pela auditoria:** `02b` (agrupamento/sinopse), `02c` (pesquisa/revisão) e o pai `P1 — integração Collector → história`.
- O fluxo funcionou; depois a seleção de fontes do grupo 2 mudou e a API marcou `synopsis_stale=true`.

## Causa raiz
A invalidação está correta, mas **não existe caminho guiado de recuperação**: a história fica parada em "obsoleta" até alguém lembrar de regenerar e revisar. O card foi dado como `done` com base numa execução anterior à mudança de fontes.

## Como resolver
1. Fluxo explícito "Atualizar sinopse": gera nova sinopse a partir das fontes selecionadas **atuais**, mostra diff da anterior e exige revisão humana antes de voltar a `defined`.
2. Quando houver custo de modelo, mostrar estimativa e pedir confirmação (sem refazer sozinho).
3. Reexecutar 02b e 02c com a seleção de fontes atual e registrar IDs de query/materiais e `as_of`.
4. Impedir envio ao roteiro enquanto `synopsis_stale=true` (já deve ocorrer; cobrir com teste).

## Controle para não repetir
- Teste: alterar a seleção de fontes → `synopsis_stale=true` → roteiro bloqueado → regenerar+aprovar → liberado.
- Regra: card de fluxo vivo só fica `done` com evidência **posterior** à última mudança de seleção; checagem na revisão.

## Critérios de aceite
- [ ] Fluxo de atualização com diff e aprovação humana implementado.
- [ ] Teste de ponta a ponta do ciclo stale → atualizado → liberado.
- [ ] 02b, 02c e o pai reexecutados com evidência atual e fechados.

## Origem
Criado em 2026-10-02 a partir dos impedimentos de 01/10 e da auditoria do usuário. Nenhuma ação deste card foi executada ainda.
