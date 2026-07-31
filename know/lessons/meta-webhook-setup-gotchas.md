---
type: lesson
scope: mailerweb
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
confidence: high
last_verified: 2026-07-23
token_policy: full
tags: [lesson, waba, whatsapp-cloud-api, webhook]
keywords: [meta, webhook, callback-url, append-slash, subscribed_apps, app-domains, embedded-signup, config_id, js-sdk, trycloudflare, verify-token, hub.challenge, override_callback_uri, per-waba, multi-ambiente, allowedhosts, vite]
aliases: [meta-webhook-setup-gotchas]
---

# Meta WABA webhook + Embedded Signup: lista de gotchas

**Contexto:** configurar inbound/status (webhook) e/ou Embedded Signup; eventos não chegam ou popup falha.
**Sintoma/Causa → Fix:**
- Callback URL com `https://` **duplicado** → corrigir a URL.
- URL **sem barra final** (`/inbound` vs `/inbound/`) → `POST 500 RuntimeError APPEND_SLASH` (Django não redireciona POST). Use a barra.
- Webhook "verde" mas **não chega evento** → `subscribed_apps` vazio: `POST /{waba_id}/subscribed_apps`.
- Popup *"domínio não incluído nos domínios do app"* → **App → Configurações → Básico → App Domains** = domínio bare (sem http/path).
- Popup *"A opção JSSDK não está ativada"* → Facebook Login for Business → Settings → **Login com SDK JavaScript = Sim** + domínios JS SDK.
- `config_id` inválido → é o **Configuration ID** do Facebook Login for Business, **≠ WABA id**.
- App Domains (config do app) **≠** verificação de domínio do negócio (Business Settings → Domínios, meta-tag no `<head>`).
- Túnel `*.trycloudflare.com` é **efêmero** → muda a cada restart e re-quebra tudo acima; use domínio fixo (staging/prod / ngrok `--domain`).
- Vite (frontend) bloqueia o host do túnel: *"This host is not allowed"* → `server.allowedHosts` precisa de `.trycloudflare.com` (**ponto na frente** = wildcard subdomínio), não `trycloudflare` cru; reinicia o container (config não faz HMR).

**Override de callback por WABA/número (rotear sem tocar o App Dashboard):**
- A Meta escolhe o destino por prioridade: **número > WABA > App Dashboard** (mais específico ganha). Trocar a URL do App Dashboard afeta **todos** os tenants/ambientes daquele App — nunca faça isso pra testar preview.
- Override por WABA: `POST /{waba_id}/subscribed_apps` com `{"override_callback_uri": "<url>", "verify_token": "<tk>"}`. **URL tem que ser https completa + o path** (`/api/v1/webhook/inbound/`), domínio cru é rejeitado; e `verify_token` é **obrigatório** (a Meta dispara o GET de verificação na hora).
- Pré-requisito: o **ambiente de destino** precisa ter a Instance daquela WABA com `waba_verify_token`+`waba_app_secret` batendo, senão o GET responde 403 → erro `(#2200) Callback verification failed HTTP 403` e o override **não** é aplicado.
- ⚠️ Verificação falhada **mantém o override anterior** (não volta pro default). Se estava apontando pro túnel e o novo falha, continua no túnel (possivelmente morto). Pra voltar ao default do App: `override_callback_uri: ""`.
- Padrão útil: 1 App Meta por ambiente (prod/staging) com URL fixa cada; enquanto não existe, override por WABA direciona só a WABA de teste.
**Verificar:** GET de verificação responde `hub.challenge` 200 quando `hub.verify_token` casa a instância; `GET /{app_id}/subscriptions` (app token `app_id|app_secret`) mostra `callback_url`+`fields` ativos; `GET /{waba_id}/subscribed_apps` mostra o `override_callback_uri` ativo por WABA.
**Relacionado:** [[security]] · domínio → mailerweb-brain `apps/webhooks.md`, `apps/integrations.md` (via [[mailerweb-bridge]]).

**Visto em:** [[daily/2026-06-19]] · [[daily/2026-07-23]] (override por WABA staging/prod)
