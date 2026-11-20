---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[work/projects/megabrain-collector/_tasks/11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)]]"
id: cl-prev-measurement-readiness-20261002
title: "Medições operacionais sem depender de chave manual: probe autenticado, SLOs e baseline sob carga"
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
  - observabilidade
  - performance
subtaskIds: []
dependencies: []
createdAt: 2026-10-02T09:00:00-03:00
updatedAt: 2026-10-02T09:00:00-03:00
---

# Medições operacionais sem depender de chave manual: probe autenticado, SLOs e baseline sob carga

Project: [[megabrain-collector|megabrain-collector]]
[[11-prevencao-de-impedimentos-recorrentes|Parent: P0 — Prevenção de impedimentos recorrentes]]
## Impedimentos tratados
- `08a` blocked: baseline autenticado impossível (container sem chave `read` utilizável; as 9 rotas autenticadas só mediram o 401).
- `07c` blocked (medir workers/banco), `08c`, `06b` (limites de custo) dependem de números reais.

## Causa raiz
Não existe um **caminho padrão e seguro para medir**: nenhuma chave de probe com escopo `read`, nenhum script versionado, nenhuma definição de "carga representativa". Cada medição vira improviso.

## Como resolver
1. Criar uma chave dedicada `probe` (escopo `read`) em `COLLECTOR_ACCESS_KEYS`, fornecida por variável de ambiente ao script, nunca ao repo.
2. Versionar `scripts/slo_probe.py` (p50/p95/max por rota, 30+ amostras, códigos HTTP) e falhar se a maioria das respostas for 401/403.
3. Medir baseline em repouso **e** com a fila de crawl/knowledge ativa; registrar em `08a`.
4. Pedir ao dono a confirmação das metas provisórias (08a).
5. Expor idade do item mais antigo de `knowledge_outbox`/`crawl_queue` (o endpoint `/v2/admin/ops/diagnostics` do 08c já entrega).

## Controle para não repetir
- O próprio probe verifica que está medindo 2xx e aborta caso contrário (evita medir só o 401).
- Probe roda a cada release e compara com o baseline anterior.

## Critérios de aceite
- [ ] Chave `probe` criada pelo dono e script versionado.
- [ ] Baseline autenticado em repouso e sob carga registrado.
- [ ] Metas confirmadas pelo dono; 08a e 07c destravadas.

## Origem
Criado em 2026-10-02 a partir dos impedimentos registrados em 01/10 e da auditoria do usuário sobre o código entregue. Nenhuma ação deste card foi executada ainda.
