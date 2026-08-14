---
token_policy: summary-first
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
tags: [lesson, python-django, celery, docker]
keywords: [rediss, ssl, celery, redis, ValueError, E_REDIS_SSL_PARAMS_AND_SCHEME_MISMATCH, production-settings-local]
aliases: [celery-redis-ssl-forcado-scheme-mismatch]
---
# Celery quebra com `redis://` quando settings força SSL incondicionalmente

**Contexto:** rodar `config/settings/production.py` localmente (ex.: pra testar Sentry
com environment real), usando `REDIS_URL`/`CELERY_BROKER_URL` locais em `redis://`
(sem TLS, container `redis-stack` comum).

**Sintoma:** qualquer `.delay()`/`apply_async()` (mesmo indireto, via signal
`post_save` → `async_audit_log_task.delay()`) explode:
```
ValueError:
SSL connection parameters have been provided but the specified URL scheme is redis://.
A Redis SSL connection URL should use the scheme rediss://.
```

**Causa:** `production.py` setava `CELERY_BROKER_USE_SSL`/`CELERY_REDIS_BACKEND_USE_SSL`
incondicionalmente (`_rediss_ssl = {"ssl_cert_reqs": ssl.CERT_NONE}`), assumindo que
produção sempre usa `rediss://`. Rodar as mesmas settings contra um Redis local sem TLS
quebra na primeira chamada Celery.

**Solução:** só setar as opções SSL se o scheme da URL correspondente for `rediss://`:
```python
if config("CELERY_BROKER_URL", default="").startswith("rediss://"):
    CELERY_BROKER_USE_SSL = _rediss_ssl
if config("REDIS_URL", default="").startswith("rediss://"):
    CELERY_REDIS_BACKEND_USE_SSL = _rediss_ssl
```

**Evitar futuro:** qualquer flag de infra hardcoded em settings de produção
(SSL, timeouts agressivos, etc.) que dependa do formato de uma env var deve checar
essa env var, nunca assumir o ambiente-alvo — settings de produção às vezes rodam
fora de produção (debug, teste manual de terceiros como Sentry).

**Visto em:** [[daily/2026-08-11]] · stack [[python-django]]
