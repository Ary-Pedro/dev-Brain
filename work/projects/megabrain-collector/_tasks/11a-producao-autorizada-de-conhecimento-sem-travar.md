---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[work/projects/megabrain-collector/_tasks/11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)]]"
id: cl-prev-authorized-extraction-20261002
title: "Destravar a produção de conhecimento real: autorização, preflight e execução sob controle do dono"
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
  - knowledge
  - llm
  - governanca
subtaskIds: []
dependencies: []
createdAt: 2026-10-02T09:00:00-03:00
updatedAt: 2026-10-02T09:00:00-03:00
---

# Destravar a produção de conhecimento real: autorização, preflight e execução sob controle do dono

Project: [[megabrain-collector|megabrain-collector]]
[[11-prevencao-de-impedimentos-recorrentes|Parent: P0 — Prevenção de impedimentos recorrentes]]
## Impedimentos tratados
- `03b` blocked: o lote real com LLM não pôde rodar (execução negada pelo classificador de permissões; autorização só conversacional).
- Cadeia que depende dela: `01b` (evidência de duas versões temporais), `02d` (critério 3), `03c`, `04a/b/c`, `06b`, `06c`, `10b/d`, `decidir-semântica…`.
- Auditoria do usuário: runtime sem evidência factual (0 claims), LLM desligado.

## Causa raiz
Uma cadeia de ~12 cards depende de **uma única ação com custo/egress** que exige permissão explícita do dono, e nada a prepara nem a torna reproduzível. O bloqueio é de processo (quem executa, com que teto, com que chave), não de código: o extractor, a cadeia de provedores, o orçamento e o gate de egress já existem e estão testados.

## Como resolver
1. Escrever o runbook `docs/runbook-extracao-llm.md`: pré-condições, comando exato, teto (`COLLECTOR_LLM_MAX_RUNS`), `COLLECTOR_LLM_ALLOWED_CLASSIFICATIONS`, onde a chave entra (arquivo de env do container, nunca no repo) e como desfazer.
2. Criar `scripts/extract_knowledge_batch.py --preflight`: valida chave presente (sem imprimir), provedor resolvido, orçamento > 0, classificação permitida e **estima** nº de documentos/caracteres do lote; sai sem chamada externa.
3. O dono executa o lote com `! <comando>` ou concede uma regra de permissão com escopo estreito (um comando, um teto). Registrar na nota 03b: instante, nº de runs, claims, rejeições, custo estimado.
4. Se o dono preferir não usar LLM: decidir formalmente a alternativa (regras determinísticas ampliadas) e **reescrever os critérios** dos cards dependentes para o que ela consegue provar, em vez de deixá-los bloqueados.
5. Auditar o resultado por amostra humana (alimenta `04a`) antes de qualquer `done`.

## Controle para não repetir
- Regra no kanban: card que depende de ação com custo/egress carrega a etiqueta `requer-autorizacao` e o **comando exato pronto** na nota; sem isso não entra em `todo`.
- `--preflight` roda em CI/manual antes de cada lote; falha se o teto for 0 ou o provedor não resolver.
- Teto sempre duro e fail-closed (já implementado): ausência de teto = zero chamadas.

## Critérios de aceite
- [ ] Runbook e `--preflight` existem e foram executados sem chamada externa.
- [ ] Decisão do dono registrada (LLM autorizado com teto X **ou** alternativa formal com critérios reescritos).
- [ ] Se autorizado: lote executado e registrado em 03b; ≥ 1 claim/observation com evidência literal consultável via `/v2/knowledge/query`.
- [ ] Cards dependentes revisados: cada um ganha o próximo passo concreto ou novo critério.

## Origem
Criado em 2026-10-02 a partir dos impedimentos registrados em 01/10 e da auditoria do usuário sobre o código entregue. Nenhuma ação deste card foi executada ainda.
