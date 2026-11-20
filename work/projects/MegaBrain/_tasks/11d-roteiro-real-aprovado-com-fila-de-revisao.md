---
pm-task: true
projectId: "[[work/projects/MegaBrain/MegaBrain|MegaBrain]]"
parentId: "[[work/projects/MegaBrain/_tasks/11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)]]"
id: mb-prev-approved-script-flow-20261002
title: "Roteiro real aprovado: fila de revisão humana e critérios dos gates calibrados"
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
  - editorial
  - qualidade
subtaskIds: []
dependencies: []
createdAt: 2026-10-02T09:10:00-03:00
updatedAt: 2026-10-02T09:10:00-03:00
---

# Roteiro real aprovado: fila de revisão humana e critérios dos gates calibrados

Project: [[MegaBrain|MegaBrain]]
Parent: [[11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes]]
## Impedimentos tratados
- `03c` blocked: saídas rejeitadas pelos gates + 429 impedem aprovar um roteiro real; sem roteiro aprovado não há entrada segura para MP4 (`04c`).
- Revisão (03b) deixou: `approved_by` informado pelo cliente, sem autenticação; UI sem `quality_gate.failures`.

## Causa raiz
Não há fila de revisão que apresente **por que** o gate reprovou e permita corrigir campo a campo; gates e modelos nunca foram calibrados contra um roteiro real aceito pelo dono.

## Como resolver
1. Exibir na UI `quality_gate.failures` (campo, cena, ação) e `approved_by`/`approved_at`.
2. Definir se `approved_by` é obrigatório e derivado de identidade autenticada.
3. Rodar a geração com a rota qualificada (card 11a), iterar nos campos reprovados e registrar o ciclo.
4. Se um critério reprovar de forma sistemática, decidir com o dono: ajustar o gate ou o prompt, nunca "aprovar média".

## Controle para não repetir
- Teste: nenhuma aprovação sem gate atual e sem pessoa registrada.
- Relatório por tentativa: tentativas, falhas por check, custo estimado.

## Critérios de aceite
- [ ] UI mostra falhas por campo/cena e aprovação com pessoa.
- [ ] Um roteiro real aprovado pelo dono registrado em 03c.
- [ ] 04c recebe entrada segura e fica executável.

## Origem
Criado em 2026-10-02 a partir dos impedimentos de 01/10 e da auditoria do usuário. Nenhuma ação deste card foi executada ainda.
