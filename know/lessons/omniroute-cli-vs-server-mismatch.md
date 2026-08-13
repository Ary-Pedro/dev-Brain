---
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
confidence: high
last_verified: 2026-08-10
token_policy: full
tags: [lesson, tooling, omniroute]
keywords: [omniroute, cli, policy, compression, resilience, api-mismatch, curl, validation-error]
aliases: [omniroute-cli-vs-server-mismatch]
---

# OmniRoute: CLI documenta uma coisa, servidor faz outra — sempre confirmar via erro de validação

## Contexto
OmniRoute v3.8.49 (proxy AI local, `~/.omniroute`). Várias subcomandos da CLI (`omniroute policy`, `omniroute compression engine set`, `omniroute resilience config set`) não fazem o que a descrição/`--help` sugere, ou fazem só parte.

## Sintoma
- `omniroute policy create/update` aceita qualquer JSON (schema Zod da CLI é `z.record(string, unknown())` — não valida nada de verdade) e retorna erro genérico `Error: 400` sem detalhe.
- `omniroute compression engine set hybrid` roda sem erro, mas `omniroute compression status` continua mostrando pipeline desligada.
- `omniroute resilience config set --base-cooldown 86400000` não existe como flag pra configurar quarentena de 24h.

## Causa
1. **Policy**: a rota real `/api/policies` é a API de lockout de conta (`src/domain/lockoutPolicy.ts` — 5 tentativas/15min), não o `PolicyEngine` de roteamento/access/budget (`src/domain/policyEngine.ts`), que existe no código mas não está exposto por essa rota nesta build.
2. **Compression**: o CLI só faz `PUT /api/settings/compression {defaultMode}`. O campo raiz `enabled` é separado e não tem flag na CLI — só dá pra ligar com `PUT` direto incluindo `{"enabled":true}`.
3. **Resilience**: a CLI só expõe `--threshold/--reset-timeout/--base-cooldown` (mapeiam pra `providerBreaker`/`connectionCooldown`), não o bloco `providerCooldown` (que tem o cap real de quarentena). E esse bloco tem hard-limit de servidor: `maxRetryCooldownMs <= 3600000` (1h) — pedir 24h retorna erro de validação explícito.

## Solução
Nunca confiar só no `--help` da CLI nem em erro genérico `Error: <status>`. Pra descobrir o schema/comportamento real:
```bash
curl -s -H "Authorization: Bearer $OMNIROUTE_API_KEY" http://localhost:20128/api/<rota>   # GET pra ver shape atual
curl -s -X PUT/PATCH ... -d '{"campo_suspeito": valor}'                                    # forçar e ler o erro de validação
```
O erro de validação (`{"error":{"details":[{"field":"...", "message":"..."}]}}`) revela o campo/limite real — é mais confiável que a doc da CLI.

## Evitar futuro
- Antes de "ativar" qualquer feature via CLI do OmniRoute, faz `GET` no settings endpoint relevante ANTES e DEPOIS do comando CLI, pra confirmar se o campo que importa mudou de verdade.
- PATCH pode dar 405 onde só PUT funciona (ex.: `/api/providers/{id}`) — testar os dois se um falhar com 405.

Visto em: [[daily/2026-08-10]]
