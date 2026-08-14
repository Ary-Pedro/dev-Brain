---
token_policy: summary-first
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
tags: [lesson, docker, ci]
keywords: [docker compose, service rename, smtp-proxy, exim, hardcoded service list, run_full_tests.sh]
aliases: [docker-compose-service-rename-quebra-script-hardcoded]
---
# Serviço renomeado no docker-compose.yml quebra script com lista hardcoded do nome antigo

**Contexto:** `mailerweb.panel.v2/scripts/run_full_tests.sh` tem um array `HEAVY_SERVICES=(web celery celery-beat frontend db redis smtp-proxy)` usado para detectar/parar a stack dev antes de rodar a suíte isolada.

**Sintoma:** `docker compose stop "${HEAVY_SERVICES[@]}"` falha com `no such service: smtp-proxy` e aborta o script inteiro (por `set -e`), mesmo com a stack dev genuinamente rodando.

**Causa:** o serviço `smtp-proxy` foi renomeado pra `exim` no `docker-compose.yml` em algum momento, e o script não foi atualizado — drift de nome de serviço não é pego por nenhum teste, só aparece na hora de rodar o script manualmente.

**Solução:** parar os serviços manualmente com os nomes reais (`docker compose config --services` lista os nomes atuais) antes de rodar o script, ou corrigir o array no script pra `exim`.

**Evitar futuro:** ao renomear um serviço no `docker-compose.yml`, `grep -rn "<nome-antigo>" scripts/ .gitlab-ci.yml` pra achar todo script/CI referenciando o nome antigo. Esse mesmo projeto já tem um padrão conhecido de drift de config (CLAUDE.md cita port table do README como stale) — tratar nomes de serviço com a mesma desconfiança.

**Visto em:** [[daily/2026-08-07]]
