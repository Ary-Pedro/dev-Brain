---
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
confidence: high
last_verified: 2026-08-03
token_policy: full
tags: [lesson, celery, temporal, worker, testing]
keywords: [CELERY_BEAT_SCHEDULE, PeriodicTask, fan-out, arg-free, workflows registrados, test_beat_schedule, worker registry]
aliases: [worker-registry-guard]
---

# Job assíncrono fora do registro estático simplesmente nunca roda

**Contexto:** qualquer worker durável (Celery beat, Temporal worker) onde jobs/workflows precisam estar
declarados num registro central para o worker sequer saber que existem.

**Sintoma evitado:** função de task/workflow existe, está correta, passa testes unitários isolados — e
**nunca executa em produção** porque não está no `CELERY_BEAT_SCHEDULE` estático (um `PeriodicTask` criado
via admin não sobrevive a ambiente novo) ou não está na lista `workflows=[...]`/`activities=[...]` do
worker. Sintoma relacionado: task que exige argumentos (`tenant_id`, `group_id`) não é agendável por beat
sem um dispatcher fan-out arg-free.

**Causa:** o registro de "o que o worker executa" é uma lista solta, editada à mão, sem verificação
automática de que todo workflow/task definido no código está de fato registrado.

**Solução:** teste de guarda que varre o(s) módulo(s) onde workflows/tasks são definidos e assere que cada
um aparece no registro do worker (`test_beat_schedule.py` no MailerWeb). Para task que precisa de args por
tenant/grupo: um dispatcher periódico arg-free que itera e dispara uma instância por entidade.

**Evitar futuro:** ao criar um novo workflow/activity/task periódica, o PR só fecha com o teste de guarda
verde — não confiar em revisão manual do registro.

**Visto em:** MailerWeb — `apps/community.md:43` (task inagendável por exigir args), `patterns.md:20-23`,
`debitos-tecnicos.md:11` (`generate_nightly_campaign_insights` ficou fora do beat estático = nunca rodou).
MegaBrain — `workflows/temporal/worker.py:50-84` registra corretamente os 4 workflows atuais; **aplicado**
2026-08-03 (commit `ac74251`, `workers/tests/test_worker_registry.py`) — teste AST estático compara todo
`@workflow.defn`/`@activity.defn` de `workflows/temporal/{create_character,create_content,render_script}.py`
contra os literais `workflows=`/`activities=` dos 4 `Worker(...)` em `worker.py`; falha nomeando o item
órfão se algum novo decorator ficar de fora do registro.
