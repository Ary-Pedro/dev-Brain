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
tags: [lesson, backend, django, security, quota]
keywords: [quota, limite, bypass, entry-point, callback, webhook, embedded-signup, _check_instance_quota, process_signup_callback, service-layer, max_instances_waba, guard]
aliases: [quota-guard-todos-entry-points]
---

# Regra de limite/quota driblada por entry-point alternativo

**Contexto:** a mesma entidade pode ser criada por mais de um caminho (view REST **e** callback/webhook/signup). A checagem de negócio (quota, limite, permissão) mora só no caminho "principal".
**Sintoma:** teto do plano respeitado pela UI/API normal, mas burlável por outro fluxo. Ex.: `max_instances_waba` valia em `InstanceViewSet.perform_create`, mas o callback do Embedded Signup (`process_signup_callback`) fazia `update_or_create` **sem** chamar `_check_instance_quota` → cliente conectava WABA ilimitada.
**Causa:** guard implementado no view, não no service; o segundo entry-point chama o service (ou o ORM) direto e pula a checagem.
**Solução:** chamar a checagem existente em **todos** os entry-points, o mais cedo possível. No callback WABA: `_check_instance_quota(tenant, "waba")` como 1º passo do `try`, **antes** de trocar o `code` de autorização (uso único da Meta) e de bater na Graph API; capturar `QuotaExceededError` e retornar o mesmo contrato de erro do fluxo (`{success: False}` / HTTP 400), sem persistir nada. Arquivo: `apps/messaging/services/provisioning_service.py`.
**Evitar futuro:** regra de negócio (quota/limite/permissão) pertence ao **service**, não ao view. Ao criar entidade limitada, liste TODOS os caminhos de criação (view, callback, webhook, task, admin, import) e garanta o mesmo guard em cada um. Teste: cenário "no limite" bloqueia **e** não persiste, por cada entry-point (ex.: `test_process_signup_callback_quota_exceeded` mocka a quota estourada e assere que nem chega a trocar o `code`).
**Relacionado:** [[python-django]] · [[security]] · SOA: lógica no `services.py` (ver `mailerweb.panel.v2/CLAUDE.md`).

**Visto em:** [[daily/2026-07-23]]
