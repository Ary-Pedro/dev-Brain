---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[work/projects/megabrain-collector/_tasks/11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)]]"
id: cl-prev-retention-completeness-20261002
title: "Fechar retenção: prazo padrão, texto integral em research_materials e janela de expiração de 23/10"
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
  - seguranca
  - retencao
  - lgpd
subtaskIds: []
dependencies: []
createdAt: 2026-10-02T09:00:00-03:00
updatedAt: 2026-10-02T09:00:00-03:00
---

# Fechar retenção: prazo padrão, texto integral em research_materials e janela de expiração de 23/10

Project: [[megabrain-collector|megabrain-collector]]
[[11-prevencao-de-impedimentos-recorrentes|Parent: P0 — Prevenção de impedimentos recorrentes]]
## Impedimentos tratados
- `09b` blocked (critérios 2 e 4 abertos).
- `research_materials` guarda **texto integral** sem `retention_until` e sem rota de expurgo; `knowledge_extraction_rejection.candidate_json` pode reter trecho rejeitado.
- 3.125 documentos têm `retention_until` entre 23 e 28/10/2026: a varredura os expurgará (e as citações derivadas) — pode apagar o corpus necessário para `03b`/`04a`.

## Causa raiz
O desenho de retenção foi feito por tabela, conforme cada feature nasceu; **nenhum inventário central** obrigava toda tabela com texto a declarar prazo e rota de apagar. Resultado: lacunas só descobertas em auditoria.

## Como resolver
1. Decidir (dono) o prazo padrão por classe e aplicar `retention_until` aos 25 documentos sem prazo e a `research_materials`.
2. Implementar `purge` de `research_materials` (rota admin + varredura) e redação de `knowledge_extraction_rejection` no expurgo do documento (estender `redact_document`).
3. **Antes de 23/10:** decidir se o prazo é estendido para cobrir `03b`/`04a`, ou exportar as amostras necessárias. Registrar a decisão.
4. Definir rotação de backup compatível e reaplicar `purge` após restore.

## Controle para não repetir
- Teste de inventário: percorre as tabelas com coluna `text/quote/justification/candidate_json` e falha se a tabela não estiver na lista de retenção de `docs/retention-and-erasure.md`.
- Alerta (08c) 7 dias antes de uma onda de expurgo grande.

## Critérios de aceite
- [ ] Decisão de prazo padrão registrada e aplicada.
- [ ] Rota/varredura de `research_materials` e redação de rejeições implementadas com testes.
- [ ] Decisão sobre a janela de 23/10 tomada antes da data.
- [ ] Teste de inventário de retenção verde; 09b desbloqueada.

## Origem
Criado em 2026-10-02 a partir dos impedimentos registrados em 01/10 e da auditoria do usuário sobre o código entregue. Nenhuma ação deste card foi executada ainda.
