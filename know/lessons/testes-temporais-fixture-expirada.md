---
token_policy: summary-first
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
tags: [lesson, testing, time]
keywords: [time-dependent-test, ttl, fixture, fake-clock, timezone, freshness]
aliases: [testes-temporais-fixture-expirada]
---

# Fixture temporal precisa controlar o relógio

**Problema:** teste de freshness falhou em 2026-11-07 embora a intenção fosse validar uma afirmação recém-publicada.

**Causa:** timestamp fixo de 2026-09-21 ficou com 47 dias, acima do TTL de 30 dias; a suíte consultou o relógio atual.

**Solução:** usar relógio injetável/falso ou timestamp relativo ao relógio congelado; quando o tempo for parte do caso, afirmar explicitamente limite e timezone.

**Prevenção:** evite fixtures envelhecíveis em testes determinísticos e registre skips/falhas por comando, sem atualizar a fixture do alvo sem autorização.

**Visto em:** [[daily/2026-11-07-regua-viva]] · megabrain-collector
