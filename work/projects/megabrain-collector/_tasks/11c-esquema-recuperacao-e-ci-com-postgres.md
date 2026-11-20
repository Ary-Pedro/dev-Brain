---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[work/projects/megabrain-collector/_tasks/11-prevencao-de-impedimentos-recorrentes|P0 — Prevenção de impedimentos recorrentes (causas raiz dos bloqueios)]]"
id: cl-prev-recovery-ci-postgres-20261002
title: Recuperação alinhada ao schema atual e CI obrigatório com PostgreSQL descartável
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
  - dba
  - release
  - testes
subtaskIds: []
dependencies: []
createdAt: 2026-10-02T09:00:00-03:00
updatedAt: 2026-10-02T09:00:00-03:00
---

# Recuperação alinhada ao schema atual e CI obrigatório com PostgreSQL descartável

Project: [[megabrain-collector|megabrain-collector]]
[[11-prevencao-de-impedimentos-recorrentes|Parent: P0 — Prevenção de impedimentos recorrentes]]
## Impedimentos tratados
- `01b` blocked: `collector.recovery` recusa o schema atual (lista fixa de tabelas); critério de recovery ficou [x] sem prova.
- 10 testes de `tests/test_postgres.py` vermelhos antes de qualquer mudança desta sessão (7 de recovery/migração, 1 de `claim_evidence.evidence_id NOT NULL`, 1 obsoleto de `discovery._schema`, 1 de WAL).
- Bugs só visíveis em Postgres (`LIKE 'x%'` literal quebrando o adaptador `?`→`%s`) passaram em todos os testes SQLite.

## Causa raiz
Três falhas de processo: (1) `recovery.py` mantém **lista fixa de tabelas** (`TABLES`) que não acompanha migrations; (2) o gate local roda só SQLite, então a divergência com Postgres só aparece em execução real; (3) um critério foi marcado cumprido sem teste reproduzível.

## Como resolver
1. Derivar o conjunto esperado de tabelas de uma fonte única (o próprio `postgres.sql`/ledger de migrations) e fazer `recovery` classificar cada tabela como `copiar da autoridade`, `recriável` ou `ignorar`, **com decisão do dono para as novas** (knowledge_*, research_*, crawl_*).
2. Corrigir ou atualizar os 3 testes não relacionados (fixture `evidence_id`, `_schema` obsoleto, WAL checkpoint).
3. Script `scripts/ci_postgres.sh`: sobe `postgres:16` efêmero (porta alta, banco `collector_test_*`), roda `tests/test_postgres.py` + extração, derruba. Foi o procedimento que achou o bug do `LIKE`.
4. Ensaio real de backup→restore→rollback do schema atual e registro dos tempos em `01b`.

## Controle para não repetir
- Teste de **drift**: falha se existir tabela em `pg_tables` que não esteja classificada no recovery.
- `scripts/ci.sh` roda o passo Postgres; PR sem ele não passa.
- Regra do kanban: critério [x] exige comando reproduzível ou link para teste na nota (revisão rejeita [x] sem evidência).

## Critérios de aceite
- [ ] `tests/test_postgres.py` 100% verde em Postgres descartável.
- [ ] Teste de drift cobre todas as tabelas atuais.
- [ ] `ci_postgres.sh` documentado e integrado ao `ci.sh`.
- [ ] Ensaio de restore do schema atual registrado; 01b desbloqueada.

## Origem
Criado em 2026-10-02 a partir dos impedimentos registrados em 01/10 e da auditoria do usuário sobre o código entregue. Nenhuma ação deste card foi executada ainda.
