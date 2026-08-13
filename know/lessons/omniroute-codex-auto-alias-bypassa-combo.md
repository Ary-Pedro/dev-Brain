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
keywords: [omniroute, codex, auto/best-coding, comboId null, model_provider, config.toml, quota, .env autoload, fill-first, fallback]
aliases: [omniroute-codex-auto-alias-bypassa-combo]
---

# Codex + OmniRoute: model `auto/*` ignora combo e sangra sua conta própria; combo só entra com `model_provider` top-level no config.toml

## Contexto
Codex CLI (via IDE, sem `--profile`/wrapper) apontado pra combo OmniRoute (`coding-quality`, strategy `p2c`), mas continuava consumindo quota da conta OpenAI pessoal do usuário em requests triviais.

## Sintoma
- `omniroute combo switch coding-quality` roda ok, UI mostra combo ativo.
- Codex (lançado direto da IDE, sem `omniroute launch-codex`) continua batendo na conexão própria `provider:"codex"` do usuário.
- Call log confirma: `comboId: null` — o combo nunca foi consultado.

## Causa
Duas causas empilhadas, cada uma mascarando a outra:

1. **`~/.codex/config.toml` sem `model_provider = "omniroute"` no nível top-level.** Só existia dentro de um perfil (`--profile`). Launch direto da IDE (sem profile flag) cai no provider default (OpenAI/Codex real), nunca toca OmniRoute.
2. **Model alias `auto/*` (ex.: `auto/best-coding`) é mecanismo TOTALMENTE separado de combo** — é scoring automático por qualidade que escolhe a "melhor" conexão disponível ignorando combo membership. Nesse ambiente ele sempre resolvia pra conexão `codex` do próprio usuário (não filtra "é minha conta paga", só otimiza qualidade). Resultado: mesmo com combo ativo, `model = "auto/best-coding"` no config.toml bypassa o combo de vez.

## Diagnóstico
```bash
# ground truth real: NUNCA confiar só na UI/CLI "combo ativo"
cat ~/.omniroute/call_logs/<data>/*.json | jq '.summary | {model, provider, comboId}'
# comboId:null = combo não foi consultado, não importa o que a UI mostra
```

## Solução
No `~/.codex/config.toml`, TOP-LEVEL (fora de qualquer `[profile.*]`):
```toml
model = "<nome-do-combo>"   # NÃO usar "auto/*" pra trabalho de coding real
model_provider = "omniroute"

[model_providers.omniroute]
name = "OmniRoute"
base_url = "http://localhost:20128/v1"
wire_api = "responses"
env_key = "OMNIROUTE_API_KEY"
requires_openai_auth = false
supports_websockets = false
```
Usar o nome do combo direto como `model` (não `auto/*`) — assim toda request passa pelo combo de verdade, com `comboId` preenchido no log.

## Relacionado: `.env` autoload é só do CLI `omniroute`, não do binário `codex`
`~/.omniroute/.env` (onde fica `OMNIROUTE_API_KEY`) só é lido automaticamente por `omniroute launch-codex` (via `buildCodexEnv` em `launch-codex.mjs`). `codex` puro (IDE direto, sem wrapper) exige a env var já presente no processo — não tem fix client-side pra isso sem tocar em shell rc file (que pode ser bloqueado por classificador de segurança se for `~/.zshrc` com secret em plaintext).

## Relacionado: fallback de baixa prioridade sem "weight baixo" de verdade
Pra colocar 1 membro do combo como "só usa se os outros falharem" (ex.: reincluir conexão própria como emergência), strategy `weighted`/`p2c` não garante isso de forma confiável — `weight` baixo só reduz probabilidade, não vira "last resort". Strategy `fill-first` resolve de verdade: tenta a ordem do array `models[]`, só avança pro próximo se o de cima falhar. Colocar o membro-fallback como ÚLTIMO item do array.

## Evitar futuro
- Nunca usar model alias `auto/*` pra roteamento sério com combo — ele bypassa combo membership inteiro. Usar o NOME do combo direto como `model`.
- Ao debugar "combo não está sendo usado", checar `comboId` no call log antes de qualquer outra coisa — é o único sinal confiável, UI/CLI podem mentir.
- Pra fallback de última instância dentro de um combo, trocar strategy pra `fill-first` e ordenar o array — não confiar em `weight` baixo.

Visto em: [[daily/2026-08-10]]
