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
injection, seguido de guardrail — LLM-judge fail-open). MegaBrain — **aplicado em 2026-08-03**
(`workers/megabrain/api.py:9de8b82`): `_wrap_user_input()` delimita `instruction`/`current_value`/
`context_data` com marcador `<<<INICIO_...>>>`/`<<<FIM_...>>>` + instrução explícita de tratar como dado,
nos 4 endpoints de assist (`suggest_text`, `suggest_block`, `genres/suggest`); limite de tamanho (1000
chars) já existia via `Field(max_length=1000)`. Sem regex de sanitização adicional (nível abaixo do
PromptGuard do MailerWeb) — suficiente pro escopo atual (operador único, sem multi-tenant).
