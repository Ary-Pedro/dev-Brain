---
tags: [lesson, temporal, postgres]
keywords: [outbox, ack, corrida, erro-terminal, idempotencia, lease]
aliases: [outbox-ack-tardio-preservar-resultado]
---

# ACK de despacho não pode apagar resultado da execução

**Contexto:** API grava outbox e worker despacha workflow fora da transação.
**Sintoma:** workflow conclui rapidamente; ACK posterior executa `error=NULL` e apaga falha real já persistida.
**Causa:** estado de transporte e resultado de domínio compartilham campo sem condição de atualização.
**Solução:** ACK marca entrega e limpa somente erro conhecido de despacho. Preservar erro de coleta/cancelamento; testar conclusão antes do retorno de `start_workflow` contra PostgreSQL real. Workflow ID estável resolve ACK perdido; não resolve por si só essa corrida.
**Evitar futuro:** nenhuma atualização de outbox deve rebaixar estado/resultado terminal. Commit de documentos exige lease/token válidos; timeout de atividade requer subprocesso reaped, não apenas timeout de thread.
**Visto em:** [[daily/2026-09-10]] · MegaBrain `radar/jobs.py`, teste `test_late_dispatch_ack_preserves_collection_error`.
