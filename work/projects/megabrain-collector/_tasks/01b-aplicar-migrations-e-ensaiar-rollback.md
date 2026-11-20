---
pm-task: true
projectId: "[[megabrain-collector|megabrain-collector]]"
parentId: "[[p1-—-restabelecer-evidência-de-runtime,-dados-e-release|P1 — Restabelecer evidência de runtime, dados e release]]"
id: cl-migration-backup-rollback-20260929
title: Aplicar migrations aditivas e ensaiar backup/restore/rollback
type: subtask
status: blocked
priority: high
start: 2026-09-30
due: ""
progress: 95
assignees:
  - "[[pedro cezar]]"
tags:
  - runtime
  - dba
  - release
  - backlog-2026-09-29
subtaskIds: []
dependencies:
  - "[[01a-levantar-runtime-e-banco-atuais|Levantar runtime e banco reais em modo seguro]]"
createdAt: 2026-09-29T12:10:00-03:00
updatedAt: 2026-10-02T02:33:00-03:00
---

# Aplicar migrations aditivas e ensaiar backup/restore/rollback

Project: [[megabrain-collector|megabrain-collector]]
Parent: [[01-estado-runtime-dados-e-release|P1 — Restabelecer evidência de runtime, dados e release]]

## Resultado esperado

Fechar gate P1 do plano: verificar migrations de conhecimento no PostgreSQL alvo, tirar backup verificável e testar restauração/rollback em ambiente isolado antes de aceitar dados LIVE.

## Base do levantamento

README.md e PLANEJAMENTO.md atuais; auditoria Makesure de 29/09 e snapshot operacional atual. Backlog planejado; não implica código ou runtime já alterado.

## Critérios de aceite
- [ ] Conferir Observation, Event e Assessment aditivos; tempos `published_at`, `observed_at`, `event_at`, `valid_from/to` e precisão/origem quando conhecidos.
- [ ] Todo registro factual requer `evidence_id` e mantém document/revision/locator/span; provar duas versões temporais sem sobrescrita.

- [x] Ledger/schema não tem drift; migration aplicada pela rotina documentada, sem SQL improvisado em produção.
- [ ] Backup restaura em banco isolado; recuperação/rollback documentados. (REABERTO 01/10: restore por pg_dump ok, mas `collector.recovery` falha — ver abaixo)
- [ ] Release continua bloqueado até aprovação do proprietário e evidência do ensaio.


## Execução e evidência — 2026-09-30

- Backup PostgreSQL real criado antes da migration; restauração executada em banco isolado e validada, sem alterar o volume de produção.
- Migration `knowledge-integrity-v1` aplicada pela rotina `collector.storage`; ledger registrado, 16 FKs validadas, `claim_evidence.evidence_id` e `knowledge_evidence.revision_id` `NOT NULL`.
- Após migration, API real respondeu `/health` e `/health/ready` com 200; endpoints de categorias e catálogo responderam 200 (3 categorias, 23 materiais).
- Critérios de migration/restore atendidos; tarefa permanece bloqueada: banco atual tem zero claims/evidence/observations/events materializados. Há 3.150 execuções/outbox marcadas concluídas, mas sem objetos factuais; extractor padrão é baseado em regras e não há base real para validar duas versões temporais sem seed/mock.
- Impedimento registrado: aguardar materialização factual real e auditável da tarefa `cl-real-knowledge-batch-20260929`; seguir para próxima subtarefa conforme instrução do usuário.

## Auditoria independente — 2026-10-01 (PostgreSQL descartável)
`tests/test_postgres.py` num PG16 descartável (`collector_test_*`, banco real intocado) com o WIP do Codex: **16 passed / 10 failed**, mesmo resultado com e sem as mudanças desta sessão ⇒ falhas pré-existentes:
- **7 testes de recovery/migração** (`test_offline_recovery_*`, `test_recovery_*`, `test_failed_migration_rolls_back_empty_target`, `test_migrate_preserves_journal_*`): `collector/recovery.py:42` exige que o schema seja exatamente `set(TABLES)|{collection_jobs,collection_hosts}`, mas o banco real tem 40 tabelas (research_*, knowledge_*, crawl_*…). A reconciliação offline **recusa o schema atual**; `migrate_sqlite.py:141` exige WAL checkpointado.
- `test_knowledge_page_and_relations_are_batched_on_postgres`: `NotNullViolation` em `claim_evidence.evidence_id` — a migration `knowledge-integrity-v1` (NOT NULL) quebrou fixture/caminho que ainda insere sem `evidence_id`.
- `test_postgres_runtime_schema_accepts_boolean_defaults`: `collector.discovery._schema` não existe mais (teste obsoleto).
**Conclusão:** o critério "recuperação/rollback documentados e ensaiados" não está provado para o schema atual. Gate P1 de release continua bloqueado. Correção exige decisão de desenho: quais tabelas novas a reconciliação copia da autoridade. Fica como pendência desta tarefa (blocked), além da materialização factual (03b).

## Auditoria PostgreSQL independente — 2026-10-01 17:00 -03:00

- PG16 descartável com schema atual: 41 tabelas; `collector.recovery` permite 26 e 6/8 testes de recovery falham antes de reconciliar. Injetar allowlist 41 apenas em memória avança até `DELETE FROM entity`, que falha por FK com `claim`; logo ampliar allowlist isoladamente seria correção falsa. `claim_evidence.evidence_id` NOT NULL também falta no inventário legado.
- Risco P0 adicional: tombstones de `changes/revoked` não redigem `knowledge_evidence.quote`, `claim_evidence.justification/locator` e outros derivados de conteúdo já expurgado. Filas `crawl_queue`, `knowledge_outbox` e `knowledge_refresh_queue` não têm política de retomada no recovery. `pg_restore` isolado (41 tabelas) funciona, mas reconciliação offline e release continuam NO-GO.
- Plano: definir posse por tabela e manifesto de schema, cópia em ordem FK/staging, expurgo transacional com rotina de conhecimento, cancelamento das filas e validação de citações/checksums; repetir testes de revogação, expiração e rollback no PG descartável. Não alterar produção ou fingir gate concluído.


## Retomada real — 2026-10-01 23:25 -03:00

- Reaberta pela ordem do proprietário no fluxo Todo → In-progress. O Docker está ativo; prioridade: comprovar backup/restore isolado e corrigir ou conter o P0 de expurgo derivado antes de qualquer “done”. Nenhuma escrita destrutiva na base principal planejada.


## Retomada e decisão — 2026-10-01 23:28 -03:00

- Backup real revalidado: `/home/pedroczar/.codex/tmp/collector-recovery-audit-20261002/collector-current.dump`, 18,186,156 bytes, SHA-256 `d504df904045df0bb35e527d2197967e967901eb062bd2f7a230e3fb197868ca`; `pg_restore --list` encontrou 199 itens. Restaurei o dump em banco PostgreSQL isolado, validei 42 tabelas públicas e 8 rejeições, e descartei o banco de auditoria. Volume primário não recebeu escrita nesta verificação.
- Reexecutei `tests/test_postgres.py -k offline_recovery` em PostgreSQL descartável: **2 passaram, 4 falharam**. Os casos de revogação/política, rollback por tombstone ausente, recusa de clientes ativos e expiração/cancelamento param em `collector/recovery.py:42` (`Unexpected schema; use matching recovery version`) antes de atingir as verificações esperadas.
- Isso confirma o impedimento conhecido: `reconcile()` aceita somente o inventário legado de tabelas, não o schema atual de 42 tabelas. Só ampliar a allowlist não resolve: auditoria anterior avançou até uma violação de FK (`entity` referenciada por `claim`). A ordem segura de cópia/reconciliação, posse das tabelas e política de redaction das projeções derivadas ainda não estão definidas/implementadas.
- **Status: blocked**, não `done`. Backup físico e restore isolado estão provados; recuperação lógica do schema atual não está. Gate de release permanece NO-GO. Próxima ação: definir manifesto/posse por tabela e reconciliação FK-safe com expurgo das projeções, então repetir o conjunto de recovery no PG descartável. Nenhuma tentativa de contornar o gate em produção.


## Retomada e auditoria de schema — 2026-10-02 01:47 -03:00

- Transição `blocked → todo → in-progress` (concluída): runtime real continua ativo; foi identificado que o gate falha antes da lógica funcional porque `recovery.py` compara as 40 tabelas atuais com o manifesto SQLite legado (`TABLES`) e depois apaga entidades antes dos filhos FK.
- Schema PostgreSQL atual inclui claims/evidências, observations, events, assessments, identidades, research materials/query links, filas, catálogo e migrações, além do journal. A compatibilidade não pode ser corrigida só ampliando uma allowlist rasa: há 18 FKs em relações de conhecimento/pesquisa e expurgo de derivados precisa ser transacional.
- Recorte de implementação: manifesto de tabelas/colunas validado entre autoridade e restore; ordenação FK para cópia/substituição de tabelas de estado corrente; journal de restore preservado, tombstones atuais re-aplicados, texto derivado revogado/expirado redigido no mesmo target; filas ativas neutralizadas e rollback transacional. O banco live permanece fora desta execução; ensaios serão em PostgreSQL descartável a partir de dump real validado.


## Ensaio com backup PostgreSQL real — 2026-10-02 02:22 -03:00

- Criei e validei um dump físico do banco de runtime; SHA-256 `ee0c1e10df32d84f8204608a286799da389b271bf2490a5cb1d97585d45ae565`, `pg_restore --list` válido. Restaurei em `collector_restore_20261002` isolado (42 tabelas), sem escrever na autoridade de produção.
- Executei a reconciliação offline com a imagem construída do worktree e dois DSNs distintos. Resultado `reconciled_not_started`; nova época UUID; 0 tombstones para reaplicar, 0 revisões de autoridade ausentes, filas ativas zeradas, fontes explícitas desabilitadas; 50.025 candidatos/4.246 itens de crawl foram copiados. Não houve aprovação de produção.
- Confirmei a época e contagens da autoridade intactas após o ensaio; descartei o banco e dump temporários do container. Reiniciei API; `/health/ready` retornou `ready`. Backup local continua disponível para recuperação.
- Regressão: `.venv/bin/pytest -q` → **491 passed, 27 skipped**; Ruff F nos cinco arquivos alterados e `git diff --check` passaram. Aviso existente: `StarletteDeprecationWarning` de TestClient/httpx. O Ruff global acusa três F401 preexistentes fora deste diff (`collector/feeds.py`, `tests/test_collector.py`, `tests/test_quality.py`).
- A inspeção factual do banco live ainda encontra 0 Observation/Event/Assessment; há 4 vínculos de evidência, porém nenhuma claim tem duas revisões evidenciais temporais. Os campos aditivos/migration permanecem; não fabriquei fatos para satisfazer critério. Esse critério de evidência temporal continua sem prova e impede fechar P1/release.


## Review independente e gate — 2026-10-02 02:33 -03:00

- Revisão do diff: identificadores SQL dinâmicos são derivados de `information_schema` e compostos com `psycopg.sql.Identifier`; manifesto falha fechado quando tabelas, colunas/tipos/nullability ou constraints diferem; cópia executa em ordem de FKs e transação única. Redação participa da transação do recovery e testes cobrem tombstone/redação, schema drift, cliente concorrente, rollback e filas.
- PostgreSQL 16 descartável: `tests/test_postgres.py` → **28 passed**, incluindo novo caso em que somente uma constraint diverge; teste rejeitou schema e preservou target. Foi identificado e corrigido erro de adaptação após incluir constraints no manifesto.
- Dump real restaurado e `reconcile()` executado novamente com build final; 42 tabelas copiadas, receipt `reconciled_not_started`, fontes desabilitadas, API reiniciada e readiness `ready`; target temporário removido.
- Resultado: recuperação/back-up aprovado nesta revisão técnica, mas **task não vai para done** enquanto critério de evidência factual temporal não tiver prova real. Banco live possui 0 observations, 0 events e 0 assessments; 4 vínculos de evidência e zero claims sustentadas por duas revisões distintas. Não inventar dado para fechar gate. Status `blocked`; desbloqueia com lote factual real auditável e prova de duas revisões preservadas (subtask `cl-real-knowledge-batch-20260929`). Release permanece NO-GO até evidência + aprovação do proprietário.


## Ensaio final após migração aditiva de aliases — 2026-10-02 03:17 -03:00

- Dump novo do PostgreSQL real antes de mudança de schema: `/tmp/collector-recovery-live-20261002-v2.dump`, SHA-256 `e83e0b57a006a5a3b6e7a5b80c0078ea4047e99601e9e2356721f473131a9fee`, archive `pg_restore --list` válido (192 entradas).
- Apliquei a tabela de ledger de revogação de alias pelo comando operacional `python -m collector.storage`, API parada; não usei SQL improvisado para migration. Confirmei tabela e zero revogações. API voltou, `/health/ready=ready`, container `healthy`, endpoint admin de aliases respondeu HTTP 200.
- Restaurei o backup pré-migration em DB isolado e executei `collector.recovery` da imagem atual. Resultado `reconciled_not_started`, schema comparado sem drift, epoch regenerado, tabela nova copiada com 0 rows; 43 tabelas/data tables copiadas e 50.025 candidatos. Autoridade continuou com mesma epoch e contagens; target e cópia temporária removidos. Backup local permanece como rollback; release não aprovado.
- `tests/test_postgres.py` em PostgreSQL 16 descartável: **30 passed**; suíte completa: **495 passed, 30 skipped**, warning conhecido TestClient/httpx; Ruff F e diff-check passaram. Commits locais cobrem recovery/schema/alias.
- Ainda blocked pelo critério de evidência temporal: DB real não possui Observation/Event/Assessment nem claim sustentada por duas revisões distintas. Não fabricar/seed esses fatos. Gate P1 continua NO-GO até lote real auditável + aprovação do proprietário.
