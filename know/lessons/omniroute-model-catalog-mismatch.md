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
tags: [lesson, tooling, omniroute, codex]
keywords: [omniroute, codex, model does not exist, api-airforce, importFreeModelsOnly, provider connection, isActive, p2c, combo, lock-in]
aliases: [omniroute-model-catalog-mismatch]
---

# Codex CLI via OmniRoute: "model does not exist in <provider>" = conexão restrita com catálogo incompleto, não bug do router

## Contexto
Codex CLI rodando via `omniroute launch-codex --profile auto-best-coding` (roteamento automático por scoring, sem combo ativo).

## Sintoma
```
The model does not exist in https://api.airforce
```
Erro sobe direto pro Codex, sem fallback automático.

## Causa
Um provider pode ter várias conexões (API keys) com catálogos de modelo DIFERENTES entre si. No caso: 3 conexões `api-airforce`, sendo 2 com `providerSpecificData.importFreeModelsOnly:true` — essas só têm 1 modelo real cacheado (`gemma3-270m:free`), e a 3ª (sem essa flag) tem 264 modelos. O router (`auto/*` alias / scoring) escolhe entre as 3 conexões achando que todas servem o catálogo completo, mas as 2 restritas só respondem pro modelo free — daí "model does not exist" pra qualquer modelo de coding.

Isso NÃO aparece no circuit breaker (`resilience breakers`) porque "model not found" é resposta 400 válida do upstream, não falha de conexão — o breaker só conta timeouts/5xx.

## Diagnóstico
```bash
# listar conexões do provider suspeito
curl -s -H "Authorization: Bearer $KEY" http://localhost:20128/api/providers | jq '.connections[] | select(.provider=="<provider>")'
# comparar catálogo real de cada conexão
curl -s -H "Authorization: Bearer $KEY" http://localhost:20128/api/providers/<connectionId>/models | jq '.models | length'
```
Conexão com poucos modelos + `importFreeModelsOnly`/similar em `providerSpecificData` = suspeita.

## Solução
Desativar a conexão restrita (reversível):
```bash
curl -X PUT http://localhost:20128/api/providers/<connectionId> \
  -H "Authorization: Bearer $KEY" -H "Content-Type: application/json" \
  -d '{"isActive":false}'
```
Nota: `PATCH` nessa rota dá `405` — só `PUT` funciona.

## Relacionado: concentração de tráfego (lock-in)
Sem combo ativo, o roteamento por scoring "sempre pega o melhor" concentra tráfego num único provider saudável (visto no dashboard: 93%/7% entre 2 providers, métrica "Diversidade de Provedores"/entropia de Shannon). Não é round-robin pela carteira inteira. Pra espalhar de verdade, criar um combo com estratégia `p2c` (ou `round-robin`) e todas as conexões saudáveis como membros:
```bash
curl -X POST http://localhost:20128/api/combos -d '{"name":"...","strategy":"p2c","enabled":true,"models":[],"config":{}}'
curl -X PUT http://localhost:20128/api/combos/<id> -d '{"models":[{"connectionId":"...","provider":"...","model":"...","weight":1}, ...]}'
omniroute combo switch <name>
```
Shape real de `models[]` (`connectionId, model, provider, weight`) não está documentado — descoberto forçando um PUT com campo qualquer e lendo o auto-preenchimento da resposta.

## Evitar futuro
- Ao investigar "model does not exist" num router multi-provider: sempre comparar catálogo por CONEXÃO, não por provider agregado — providers com múltiplas keys podem ter tiers/restrições diferentes por key.
- `omniroute combo suggest` (scoring automático de combo) retorna 404 nesta build (não implementado/montado) — não perder tempo tentando usá-lo, ir direto pra combo manual.

Visto em: [[daily/2026-08-10]]
