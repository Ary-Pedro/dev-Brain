---
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
confidence: high
last_verified: 2026-08-02
token_policy: full
tags: [lesson, ai, error-handling, backend]
keywords: [ValueError, AIProfileSuspended, AICreditsExhausted, LLMIndisponivel, substring, exceção tipada]
aliases: [ai-error-typed-not-substring]
---

# Erro de chamada de IA precisa de tipo próprio, nunca `Exception` genérica decidida por substring

**Contexto:** qualquer serviço que chama um provider de LLM e precisa reagir diferente a cada causa de falha
(quota, chave inválida, provider fora do ar, resposta vazia/inválida).

**Sintoma evitado:** o chamador recebe `ValueError`/`RuntimeError` genérico e decide o que fazer **por
substring da mensagem** — frágil a qualquer mudança de texto do provider, e obriga todo `except` a repetir a
lógica de parsing.

**Causa:** modelar a falha de IA como uma exceção só, guardando a causa apenas no texto da mensagem.

**Solução:** uma exceção por causa real (`AIProfileSuspended`, `AICreditsExhausted`, timeout, quota-do-modelo)
e o chamador faz `except TipoEspecifico` — sem parsing de string.

**Evitar futuro:** ao integrar um provider de LLM, definir a taxonomia de exceções **antes** de escrever o
`try/except` do primeiro endpoint. Se o catch-all (`except (TipoA, TipoB): raise HTTPException(503, ...)`)
já está em mais de um lugar, é sinal de que falta granularidade.

**Visto em:** MailerWeb — `apps/ai_engine.md:58-59` (migração de `ValueError` genérico para exceção tipada).
MegaBrain — **aplicado em 2026-08-03** (`workers/megabrain/api.py:9de8b82`): os 4 `except (LLMIndisponivel,
RuntimeError): raise HTTPException(503, ...)` de `suggest_text`/`suggest_block`/`genres/suggest` viraram
`except LLMIndisponivel: 503` + `except RuntimeError: 500` — `LLMIndisponivel` já é subclasse de
`RuntimeError`, então o catch-all colapsava bug real (config ausente, dado inconsistente) na mesma resposta
"assistente indisponível". Testes em `workers/tests/test_ai_assist.py`.
