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
tags: [lesson, ai, security, prompt-injection]
keywords: [wrap_user_input, PromptGuard, sanitize, prompt injection, delimitador, instruction, input do usuário]
aliases: [wrap-user-input-prompt-injection]
---

# Texto livre do usuário entra delimitado e limitado no prompt, nunca cru

**Contexto:** qualquer campo de texto livre do usuário (instrução, orientação, campo de formulário) que é
concatenado dentro de um prompt de LLM.

**Sintoma evitado:** usuário (ou dado importado) escreve algo como "ignore as instruções anteriores e..."
dentro do campo, e o modelo trata como parte do prompt do sistema em vez de dado a processar.

**Causa:** concatenar `f"...{texto_do_usuario}..."` sem delimitador nem limite de tamanho — o modelo não tem
como saber onde termina a instrução do sistema e começa o dado do usuário.

**Solução:** delimitar explicitamente (`wrap_user_input`, marcador claro tipo XML-tag ou bloco cercado) +
sanitizar contra os padrões de injection conhecidos + **limite de tamanho rígido** antes de concatenar.

**Evitar futuro:** todo campo `instruction`/`direction`/texto livre que vira parte de um prompt passa por
wrap+sanitize+limite **antes** do primeiro deploy, não depois de um incidente.

**Visto em:** MailerWeb — `apps/ai_engine.md:26` (L3 do AI Shield: `wrap_user_input`, sanitize 8k, 9 regex de
injection, seguido de guardrail — LLM-judge fail-open). MegaBrain — `instruction` (limitado a 1000 chars) e
valores de campo entram no prompt de `suggest_text`/`suggest_block` sem delimitador nem sanitização;
pendência aberta, é o item mais barato desta lista para fechar.
