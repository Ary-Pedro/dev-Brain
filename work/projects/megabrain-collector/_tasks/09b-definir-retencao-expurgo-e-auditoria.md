---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[09-seguranca-retencao-e-governanca-de-dados|P1/P2 — Fechar segurança, retenção e governança do acervo]]"
id: cl-retention-erasure-20260929
title: Definir retenção, expurgo e auditoria de dados
type: subtask
status: blocked
priority: medium
start: 2026-10-01
due: ""
progress: 60
assignees:
  - "[[pedro cezar]]"
tags:
  - security
  - data-governance
  - retention
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[01b-aplicar-migrations-e-ensaiar-rollback|Aplicar migrations aditivas e ensaiar backup/restore/rollback]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-01T16:40:00-03:00
---

# Definir retenção, expurgo e auditoria de dados

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[09-seguranca-retencao-e-governanca-de-dados|P1/P2 — Fechar segurança, retenção e governança do acervo]]

## Resultado esperado

Inventariar text source, documentos/versionamento, claims, logs e artefatos; fechar regra de retenção e executar rotas de erasure/purge só com processo aprovado.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite

- [x] Política documenta o que se guarda, prazo, base/justificativa e efeito em referências downstream.
- [ ] Expurgo irreversível tem confirmação, escopo, trilha auditável e backup/retention compatíveis.
- [x] Segredos, texto bruto e dados de usuário têm tratamento separado.
- [ ] Política alcança derivados descartáveis (embeddings, cache, Mongo/grafo quando existirem); revogação bloqueia retorno imediatamente e há expurgo verificável.

## Execução — 2026-10-01
- **Política:** `docs/retention-and-erasure.md` (branch `agent/backlog-loop`, commit `b6bfe17`) — inventário por tabela (prazo, rota de apagar, situação), regras e decisões pendentes. Números conferidos no Postgres real (agregados): `changes` 3.150 docs; 3.125 com `retention_until` (23–28/10/2026), 25 sem prazo; sem `retention_sweep_failed` nos logs.
- **Defeito encontrado e corrigido (alto):** `journal.purge` fazia tombstone só em `changes`; o trecho literal do texto-fonte sobrevivia em `knowledge_evidence.quote` e `claim_evidence.justification` (provado com teste de caracterização antes do fix). Agora `knowledge_records.redact_document` revoga e redige essas linhas e revoga observation/event/assessment ligadas; é idempotente (reexecutar `purge` repara estado parcial). Testes `test_document_purge_erases_quoted_source_text_from_derived_knowledge`, `test_purge_of_unknown_document_*`; suíte 479 passed (2 falhas de baseline do worktree); os dois testes principais também passaram em **PostgreSQL descartável**.
- **Atenção operacional:** a partir de 2026-10-23 a varredura expurgará ~3.100 documentos web já coletados (e as citações derivadas). Extrair/rotular (03b, 04a) antes ou estender o prazo por decisão.
- **Critérios [x]:** 1 (política documentada) e 3 (segredos / texto bruto / dado de usuário separados).
- **Critério 2 aberto:** confirmação, escopo e trilha (tombstone + `revoked`) existem; falta compatibilidade com backup (rotação não definida; expurgo não alcança `pg_dump` — reaplicar `purge` após restore).
- **Critério 4 aberto:** não há embeddings/cache/grafo hoje; mas `research_materials` guarda **texto integral sem retenção e sem rota de expurgo**, e `knowledge_extraction_rejection.candidate_json` pode reter trecho rejeitado. Sem fechar esses dois, a política não alcança todos os derivados.
- **Decisões do proprietário (motivo do `blocked`):** prazo padrão para documentos sem `retention_until` e para `research_materials`; poda de filas arquivadas; aprovar rota de expurgo de `research_materials` e redação de rejeições; política de rotação de backup.
